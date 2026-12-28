#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Docusign_Esignature_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DocusignEsignatureContracts2.Accounts.FavoriteTemplates.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.FavoriteTemplates.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Update.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Delete.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Folders.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Folders.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Folders.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Folders.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Folders.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Folders.Update.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.Brands.List.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.Brands.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.Brands.Update.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.Brands.Update.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.Brands.Delete.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.Brands.Delete.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.Users.List.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.Users.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.Users.Update.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.Users.Update.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.Users.Delete.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.Users.Delete.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.Create.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.Update.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Groups.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Groups.Delete.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.IdentityVerification.List.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.IdentityVerification.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.PaymentGatewayAccounts.List.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.PaymentGatewayAccounts.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.PermissionProfiles.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.PermissionProfiles.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.PermissionProfiles.Create.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.PermissionProfiles.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.PermissionProfiles.Update.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.PermissionProfiles.Delete.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Powerforms.FormData.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Powerforms.FormData.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Powerforms.Senders.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Powerforms.Senders.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Powerforms.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Powerforms.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Powerforms.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Powerforms.Create.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Powerforms.DeleteAccountIdRequest.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Powerforms.DeleteAccountIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Powerforms.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Powerforms.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Powerforms.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Powerforms.Update.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Powerforms.DeleteAccountIdPowerFormId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Powerforms.DeleteAccountIdPowerFormId.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Seals.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Seals.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.SearchFolders.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.SearchFolders.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Get.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Update.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.Tabs.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.Tabs.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.Tabs.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.Tabs.Update.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Settings.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Settings.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DocusignEsignatureContracts2.Accounts.SharedAccess.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.SharedAccess.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.SharedAccess.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.SharedAccess.Update.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.SignatureProviders.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.SignatureProviders.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Signatures.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Signatures.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Signatures.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Signatures.Create.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Signatures.UpdateAccountIdRequest.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Signatures.UpdateAccountIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Signatures.GetAccountIdSignatureId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Signatures.GetAccountIdSignatureId.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Signatures.UpdateAccountIdSignatureIdQuery.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Signatures.UpdateAccountIdSignatureIdQuery.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Signatures.DeleteAccountIdSignatureId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Signatures.DeleteAccountIdSignatureId.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Signatures.GetAccountIdSignatureIdImageType.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Signatures.GetAccountIdSignatureIdImageType.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Signatures.UpdateAccountIdSignatureIdImageType.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Signatures.UpdateAccountIdSignatureIdImageType.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Signatures.DeleteAccountIdSignatureIdImageType.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Signatures.DeleteAccountIdSignatureIdImageType.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.SigningGroups.Users.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.SigningGroups.Users.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.SigningGroups.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.SigningGroups.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.SigningGroups.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.SigningGroups.Create.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.SigningGroups.UpdateAccountIdRequest.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.SigningGroups.UpdateAccountIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.SigningGroups.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.SigningGroups.Delete.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.SigningGroups.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.SigningGroups.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.SigningGroups.UpdateAccountIdSigningGroupId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.SigningGroups.UpdateAccountIdSigningGroupId.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.SupportedLanguages.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.SupportedLanguages.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.TabDefinitions.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.TabDefinitions.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.TabDefinitions.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.TabDefinitions.Create.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.TabDefinitions.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.TabDefinitions.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.TabDefinitions.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.TabDefinitions.Update.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.TabDefinitions.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.TabDefinitions.Delete.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.HtmlDefinitions.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.HtmlDefinitions.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Get.route", expected: 6) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Update.route", expected: 6) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Tabs.Get.route", expected: 6) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Tabs.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.UpdateAccountIdTemplateIdRequest.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.UpdateAccountIdTemplateIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.UpdateAccountIdTemplateIdDocumentId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.UpdateAccountIdTemplateIdDocumentId.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Documents.ResponsiveHtmlPreview.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Documents.ResponsiveHtmlPreview.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.HtmlDefinitions.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.HtmlDefinitions.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Lock.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Lock.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Lock.Create.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Lock.Create.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Lock.Update.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Lock.Update.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Lock.Delete.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Lock.Delete.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Notification.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Notification.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Notification.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Notification.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.List.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.UpdateAccountIdTemplateIdRecipientId.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.UpdateAccountIdTemplateIdRecipientId.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.UpdateAccountIdTemplateIdRequest.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.UpdateAccountIdTemplateIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.DeleteAccountIdTemplateIdRequest.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.DeleteAccountIdTemplateIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Recipients.DeleteAccountIdTemplateIdRecipientId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Recipients.DeleteAccountIdTemplateIdRecipientId.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Views.Edit.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Views.Edit.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.ScheduledSending.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.ScheduledSending.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.ScheduledSending.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.ScheduledSending.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.ScheduledSending.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.ScheduledSending.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.Create.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.Get.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Workflow.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Workflow.Delete.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.AutoMatch.Update.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.AutoMatch.Update.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.List.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Create.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.UpdateAccountIdRequest.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.UpdateAccountIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Get.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.UpdateAccountIdTemplateIdRequest.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.UpdateAccountIdTemplateIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.UpdateAccountIdTemplateIdTemplatePart.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.UpdateAccountIdTemplateIdTemplatePart.route)
            }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.Delete.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.Delete.route) }
            Self.record("DocusignEsignatureContracts2.Accounts.Templates.ResponsiveHtmlPreview.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts2.Accounts.Templates.ResponsiveHtmlPreview.route)
            }
        }
    }
#endif
