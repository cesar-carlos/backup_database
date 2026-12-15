# Operação do servidor e transferências

[Documentação](../README.md) · [Instalação](../install/installation_guide.md) · [Interface e serviço](../architecture/service-interface.md)

## Abertura, bandeja e encerramento

O executor é único entre sessões do Windows. Com o serviço registrado, cada
sessão pode abrir sua própria interface administrativa. Uma segunda abertura
manual na mesma sessão tenta restaurar a janela existente. A abertura automática
da interface com o serviço registrado termina silenciosamente.

O serviço funciona sem janela. Fechar a interface administrativa mantém o
serviço em execução. Sem serviço, sair da aplicação encerra os agendamentos
locais, as conexões, o banco e a bandeja antes de liberar o controle de
instância. Há limites de tempo para as etapas de encerramento.

A aplicação só oculta a janela na bandeja quando o ícone está disponível.
Em builds de produção, uma falha ao adquirir o controle de instância impede
a abertura de outra instância (`fail_open` desabilitado).

## Temporários e retenção

A limpeza do servidor consulta historicos em todos os estados, pois uma quebra
durante o envio em versões antigas podia deixar o backup marcado como concluído.
O prazo padrão para temporários é de 24 horas, inclusive após falha de envio.
Se precisar recuperar um arquivo de uma execução com erro, copie-o para
fora da pasta temporária antes desse prazo. Referências recentes e backups
ativos impedem a exclusão.

A limpeza protege raizes configuradas, diretorios por tipo, destinos locais,
links e caminhos fora das pastas temporarias. Ela revalida idade e atividade
antes de apagar. Arquivos sem historico ou fora das pastas configuradas nao sao
varridos automaticamente. Alterar/remover um agendamento pode exigir revisao
manual dos arquivos antigos.

## FTP/FTPS

O envio usa `.part` e so renomeia depois da validacao. Retomada usa `REST` +
`STOR`; reaproveitar um parcial exige verificacao de conteudo, mesmo quando
seu tamanho ja coincide. Sem hash remoto, isso exige download de verificacao.

O arquivo final existente tambem exige comparacao de conteudo para ser reutilizado;
igualdade de tamanho sozinha nao comprova que seja o mesmo backup. Um envio novo
sem retomada ainda respeita a opcao de validacao forte configurada no destino.
O sidecar `.sha256` registra o hash local, mas nao substitui a verificacao remota.

Falha inconclusiva de integridade (por exemplo, hash indisponivel ou read-back
interrompido), retorno falso do envio e falha de renomeacao preservam o `.part`.
Divergencia confirmada na validacao provoca tentativa de excluir o parcial.
Ele nunca e promovido a arquivo final sem passar pela validacao exigida.

O transporte transmite um fluxo de bytes, nao arquivos independentes por bloco.
A retomada consulta `SIZE` e envia o restante com `REST <offset>` seguido de
`STOR`; o aceite inicial nao basta, e necessario receber a confirmacao final.
O nome parcial inclui a identidade da execucao/destino. A reutilizacao depende
de manter o mesmo nome nas tentativas; uma nova execucao com outro `runId` nao
descobre automaticamente parciais antigos. Sem identidade, o nome e aleatorio.

Cancelamento aborta controle e dados sem enviar `QUIT` concorrentemente. Se
`keepPartOnCancel` estiver desativado, outra sessao tenta apagar o parcial;
falhas de acesso/rede sao registradas e podem deixar o parcial no destino.
Timeout invalida a sessao para nao reutilizar respostas atrasadas. O download
de verificacao tem timeout de inatividade e confere o tamanho recebido.

Erros de conexao durante `SIZE` nao significam ausencia do arquivo. Respostas
malformadas ou encerramento pelo servidor (`421`) invalidam a sessao, impedindo
que uma resposta atrasada seja usada no comando seguinte. Falhas de transporte
durante HASH ou read-back encerram a tentativa; nao se repete `RETR` nem se
testam comandos alternativos na mesma conexao comprometida. Respostas negativas
normais para comandos de hash ainda permitem tentar outro metodo de validacao.
Se a integridade de um arquivo final existente ficar inconclusiva, a tentativa
para sem autorizar sua substituicao. A proxima tentativa abre nova conexao e
consulta novamente o tamanho remoto antes de escolher o offset de retomada.

## Limpeza após o envio

Em execuções locais, o histórico permanece em andamento durante o envio.
Antes de enviar, o serviço grava o caminho, o tamanho e a hora de progresso
do arquivo gerado. Na inicialização, a recuperação considera tanto a hora
de início quanto a do último progresso para identificar execuções paradas.
O aviso de sucesso só é enviado depois de confirmar os destinos e gravar
o resultado. Uma falha de notificação não altera o resultado do backup.
Se houver cancelamento durante o envio, o original é preservado e a limpeza
é ignorada. Um arquivo já recebido pelo destino pode permanecer lá.

Em agendamentos locais sem destinos, o original permanece na pasta de backup
mesmo quando há uma cópia temporária para transferência. Monitore o espaço
nessa pasta, pois a retenção dos destinos não se aplica a ela. A proteção
contra limpeza periódica é gravada nas métricas da execução
(`preserveOriginal`). Históricos antigos sem essa indicação mantêm a
política anterior.

O agendador só aplica a retenção nos destinos que confirmaram o envio.
Se a cópia local funcionar e o Drive falhar, a execução registra erro e
apenas o destino local passa pela limpeza. Se o prazo global expirar ou
a quantidade de resultados divergir da quantidade de destinos, a limpeza
fica adiada para todos. Confira o espaço disponível se as falhas persistirem.

## Disponibilidade para download

Em um comando remoto, o servidor só registra sucesso depois de preparar o
arquivo para download. Se a transferência falhar, a etapa `staging_failed`
fica no histórico e o original permanece sujeito à limpeza de temporários.
Em uma execução local, a falta da cópia auxiliar não invalida o envio
confirmado ao destino.

A preparação usa uma pasta de trabalho separada. O serviço confere tamanho
e data de modificação da origem antes de publicar a cópia. O prazo de
download conta a partir da cópia. Mantenha espaço para a nova cópia e a
anterior durante a substituição. Se o serviço for interrompido durante a
operação, verifique as pastas `.staging-*` antes de liberar espaço.

O cliente aguarda as gravações de retomada antes de remover o arquivo
`.part.meta.json`. Se o Windows bloquear a exclusão após a validação e
a gravação do backup, o cliente registra um aviso e mantém o download
concluído. A próxima solicitação sem arquivo parcial tenta remover os
metadados restantes.

## Google Drive

### Falha ao renovar o acesso

Uma rejeição `invalid_grant` interrompe as tentativas automáticas desse
envio. Falhas temporárias na renovação (HTTP 408, 429 e 5xx, além de
falhas de transporte) permitem novas tentativas dentro dos limites do
agendador. Procure por `Google OAuth: falha na renovação de acesso`
nos arquivos `app_*.log` do servidor no horário da falha. Confira o código
HTTP e o campo `error_subtype`, se presente. Não envie credenciais nem
respostas OAuth completas ao suporte.

Se a falha ocorrer cerca de sete dias após a autorização, confira o projeto
do cliente usado pelo servidor em **Google Auth Platform → Audience**.
Para um app externo em **Testing** com o escopo `drive.file`, o Google
[limita a validade do token de renovação a sete dias](https://developers.google.com/identity/protocols/oauth2#expiration).
O código `invalid_grant` também pode ocorrer por outros motivos. Compare
a data da autorização da mesma conta com a falha antes de concluir a causa.

Após revisar a configuração, faça login novamente no destino, teste a
conexão e confira se o próximo backup chegou à pasta esperada.

### Envio de arquivos

Até 5 MiB, o envio simples reutiliza o ID gerado nas tentativas da mesma
chamada. Se a resposta se perder, o aplicativo pode consultar esse ID antes
de enviar novamente.

Acima de 5 MiB, o aplicativo envia blocos de 1 MiB e salva o progresso em
disco. Após uma interrupção, uma nova tentativa pode recuperar a sessão se
a origem ainda existir e coincidirem a conta, a pasta de destino, o nome,
o tamanho e o MD5. Uma sessão expirada exige reiniciar o envio.

A confirmação exige que tamanho e MD5 correspondam ao original. Se faltarem
metadados, o aplicativo consulta o Drive novamente. A ausência persistente
impede confirmar o sucesso. Se houver divergência, o aplicativo tenta apagar
o arquivo divergente e não repete o envio automaticamente.

Cada tentativa usa uma conexão própria, encerrada ao terminar, cancelar ou
ficar dois minutos sem progresso. Falhas transitórias e limites de requisições
podem gerar novas tentativas. Uma recusa de permissão encerra a tentativa.
Se o servidor já tiver concluído o envio quando ocorrer o cancelamento,
confira se o arquivo permaneceu no destino.

## Atualização e diagnóstico

### Rejeicao do processo na comunicacao local

`peer_rejected reason=process_image_unavailable` significa que o pipe foi
encontrado, mas o Windows nao forneceu o caminho do executavel do outro processo.
Isso pode ocorrer por falta de permissao entre a conta do servico e a sessao
interativa. Nessa rejeicao, o pedido de backup ainda nao foi enviado.

Antes de abrir ou atender o pipe, o aplicativo acrescenta ao proprio processo
somente `PROCESS_QUERY_LIMITED_INFORMATION` para usuarios autenticados,
preservando a DACL existente. Isso permite validar o caminho completo entre
contas e sessoes; nao concede leitura de memoria, escrita ou encerramento.
Falhas nessa preparacao bloqueiam a conexao. Executaveis de outro diretorio
continuam rejeitados, sem fallback para executar backups localmente.

Os logs incluem `ipc_security_setup_failed` ou `ipc_peer_rejected`, a operacao
nativa e `win32=<codigo>` (por exemplo, `OpenProcess win32=5` indica acesso
negado). A validacao do lado do servico registra `ipc_server_connection_failed`.
Para aplicar a correcao, atualize e reinicie tanto o servico quanto a interface;
atualizar apenas a interface nao altera as permissoes de um servico antigo.
Se persistir, registre o codigo nativo, PID e versoes dos dois processos.

### Conexao travada ou cliente sem mensagem

A escrita de comandos tem prazo limitado pelo timeout de conexao IPC. Se esse
prazo expirar apos abrir o canal, o resultado e incerto: parte ou toda a mensagem
pode ter sido recebida. A interface mantem a identificacao da tentativa para
consultar a mesma execucao, sem criar automaticamente outro backup.

O servidor encerra conexoes que nao concluem a primeira mensagem dentro do prazo
de conexao (`request_read_timeout`). Esse prazo e cancelado ao receber a mensagem
completa e nao limita a duracao do backup. A espera nativa por novos clientes roda
fora do loop que processa timers e encerramento. Se a criacao do descritor de
seguranca do pipe falhar, o servidor nao inicia com permissoes padrao.

Uma leitura que expira invalida e fecha o canal: uma resposta atrasada nao pode
ser usada por uma nova solicitacao. No encerramento, o servidor cancela a espera
nativa pendente antes de liberar o pipe para reinicio. Excecoes do manipulador
sao registradas como `ipc_connection_handler_failed`, encerram a conexao afetada
e permitem atender novos clientes. A perda da conexao nao cancela o backup nem
autoriza a interface a executa-lo localmente.

Fechar o acompanhamento tambem interrompe a espera pelo status inicial. Uma
resposta tardia dessa consulta nao dispara o backup. Respostas de execucao com
campos invalidos ou sucesso marcado como incerto preservam a identificacao da
tentativa: repetir a solicitacao consulta a mesma execucao no servico.

As operacoes de iniciar e parar o IPC sao serializadas tambem na camada do
servico. Uma abertura durante a parada aguarda o encerramento e cria um novo
servidor; aberturas simultaneas preservam os callbacks e a geracao da primeira.

Veja [auto update](../install/auto_update_setup.md) e
[testes de atualizacao](../install/testing_auto_update.md). Para investigacao,
registre modo de execucao, versao, etapa e mensagem de erro; nao publique tokens,
senhas ou o conteudo completo do `.env`.

## Recuperação após falhas de envio

Os logs FTP ocultam comandos de autenticacao e ecos das credenciais conhecidas.
Depois de falhas transitorias, a protecao de disponibilidade dos destinos
FTP, Google Drive, Dropbox e Nextcloud permite uma tentativa de recuperacao por
vez. Cancelamento, falha de integridade, configuracao invalida ou excecao durante
essa tentativa liberam a reserva; nao deixam o destino bloqueado indefinidamente.
Erros nao transitorios nao contam como sucesso nem como falha de conectividade.

### Dropbox e retomada de uploads

No Dropbox, uma repeticao apos perda da resposta usa o mesmo caminho com
`mode=overwrite` e `autorename=false`, tanto no envio simples quanto no commit
da sessao em partes. O arquivo anterior nao e apagado antes do envio. Uma nova
tentativa de upload resumivel recupera a sessao persistida e consulta o offset
confirmado pelo servidor. Dropbox e Google Drive preservam checkpoints
criptografados, vinculados a conta, destino e conteudo, com bloqueio entre
processos. Sessoes expiradas reiniciam com seguranca; a confirmacao exige tamanho
e hash. Gravações pendentes mantem o bloqueio mesmo apos timeout, e callbacks
de tentativas encerradas nao podem alterar o checkpoint. A retomada ocorre na
proxima tentativa, desde que o arquivo de origem ainda esteja disponivel.
Os argumentos dos uploads sao codificados como JSON ASCII para aceitar nomes
com aspas e caracteres Unicode. Cancelamento interrompe a leitura do envio
simples e impede o finish se detectado antes do commit; um commit ja enviado
pode ter sido concluido remotamente mesmo que sua resposta se perca.
No FTP, cancelamento durante SIZE impede iniciar ou retomar o envio seguinte.

Logs de comunicacao ocultam campos sensiveis em mapas e listas aninhados.
Consulte [seguranca dos logs](../security/logging-and-secrets.md) para os limites,
exportacao de registros antigos e cuidados antes de enviar um diagnostico.
