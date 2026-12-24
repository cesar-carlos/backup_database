# Notificações por e-mail

- Para cadastro e teste, siga [notification_provider](../lib/application/providers/notification_provider.dart) e [email_configuration_tester](../lib/application/services/notification/email_configuration_tester.dart). Para decisão de envio, veja [notification_event_policy](../lib/application/services/notification/notification_event_policy.dart) e [backup_notification_dispatcher](../lib/application/services/notification/backup_notification_dispatcher.dart).
- Isole o transporte em [email_service](../lib/infrastructure/external/email/email_service.dart) ou [oauth_smtp_service](../lib/infrastructure/external/email/oauth_smtp_service.dart). Use servidor simulado, sem envio a destinatários reais. Falha de notificação não muda o resultado já registrado do backup.
- Para detalhes de configuração, localize o provedor no [guia SMTP e OAuth](../docs/email/guia_funcionamento_notificacoes_email_smtp_oauth.md).

**Testes** · [notification_provider](../test/unit/application/providers/notification_provider_test.dart) · [notification_service](../test/unit/application/services/notification_service_test.dart) · [email_service](../test/unit/infrastructure/external/email/email_service_test.dart) · [oauth_smtp_service](../test/unit/infrastructure/external/email/oauth_smtp_service_test.dart)
