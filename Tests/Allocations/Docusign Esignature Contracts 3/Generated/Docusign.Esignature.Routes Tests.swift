#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Docusign_Esignature_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DocusignEsignatureContracts3.Accounts.UnsupportedFileTypes.List.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.UnsupportedFileTypes.List.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Authorization.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Authorization.Create.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Authorization.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Authorization.Get.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Authorization.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Authorization.Update.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Authorization.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Authorization.Delete.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent.List.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Authorizations.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Authorizations.List.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Authorizations.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Authorizations.Create.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Authorizations.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Authorizations.Delete.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.List.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Get.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CloudStorage.List.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.List.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Create.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CloudStorage.DeleteAccountIdUserIdRequest.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.DeleteAccountIdUserIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Get.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CloudStorage.DeleteAccountIdUserIdServiceId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.DeleteAccountIdUserIdServiceId.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CustomSettings.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CustomSettings.List.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Update.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Delete.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Get.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Update.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Delete.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Profile.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Profile.Get.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Profile.Update.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Profile.Update.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Settings.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Settings.Get.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Settings.Update.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Settings.Update.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Signatures.List.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Signatures.List.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Signatures.Create.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Signatures.Create.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Signatures.UpdateAccountIdUserIdRequest.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Signatures.UpdateAccountIdUserIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Signatures.GetAccountIdUserIdSignatureId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Signatures.GetAccountIdUserIdSignatureId.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Signatures.UpdateAccountIdUserIdSignatureIdQuery.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Signatures.UpdateAccountIdUserIdSignatureIdQuery.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Signatures.DeleteAccountIdUserIdSignatureId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Signatures.DeleteAccountIdUserIdSignatureId.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Signatures.GetAccountIdUserIdSignatureIdImageType.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Signatures.GetAccountIdUserIdSignatureIdImageType.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Signatures.UpdateAccountIdUserIdSignatureIdImageType.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Signatures.UpdateAccountIdUserIdSignatureIdImageType.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Signatures.DeleteAccountIdUserIdSignatureIdImageType.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Signatures.DeleteAccountIdUserIdSignatureIdImageType.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.List.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Create.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.UpdateAccountIdQuery.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.UpdateAccountIdQuery.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Delete.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.Get.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Users.UpdateAccountIdUserId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Users.UpdateAccountIdUserId.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Views.Console.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Views.Console.Create.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Watermark.Preview.Update.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Watermark.Preview.Update.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Watermark.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Watermark.Get.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Watermark.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Watermark.Update.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages.List.route", expected: 6) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages.List.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Create.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Get.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Update.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Delete.route)
            }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.List.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Create.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Get.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Update.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Workspaces.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Workspaces.Delete.route) }
            Self.record("DocusignEsignatureContracts3.Accounts.Provisioning.Get.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts3.Accounts.Provisioning.Get.route) }
        }
    }
#endif
