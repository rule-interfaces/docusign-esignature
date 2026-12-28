#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Docusign_Esignature_Calls_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DocusignEsignatureContracts.API.ServiceInformation.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts.API.ServiceInformation.Get.route) }
            Self.record("DocusignEsignatureContracts.API.Resources.Get.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.Resources.Get.route) }
            Self.record("DocusignEsignatureContracts.API.Accounts.Create.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.Accounts.Create.route) }
            Self.record("DocusignEsignatureContracts.API.Accounts.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts.API.Accounts.Get.route) }
            Self.record("DocusignEsignatureContracts.API.Accounts.Delete.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.Accounts.Delete.route) }
            Self.record("DocusignEsignatureContracts.API.BillingPlans.List.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.BillingPlans.List.route) }
            Self.record("DocusignEsignatureContracts.API.BillingPlans.Get.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.BillingPlans.Get.route) }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.Notary.Journals.List.route", expected: 2) {
                Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.Notary.Journals.List.route)
            }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.List.route", expected: 2) {
                Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.List.route)
            }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Create.route", expected: 2) {
                Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Create.route)
            }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Get.route", expected: 2) {
                Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Get.route)
            }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Update.route", expected: 2) {
                Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Update.route)
            }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Delete.route", expected: 2) {
                Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Delete.route)
            }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.Notary.Get.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.Notary.Get.route) }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.Notary.Create.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.Notary.Create.route) }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.Notary.Update.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.Notary.Update.route) }
            Self.record("DocusignEsignatureContracts.API.CurrentUser.PasswordRules.Get.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.CurrentUser.PasswordRules.Get.route) }
            Self.record("DocusignEsignatureContracts.API.Diagnostics.RequestLogs.List.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.Diagnostics.RequestLogs.List.route) }
            Self.record("DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Delete.route", expected: 2) {
                Benchmark.consume(DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Delete.route)
            }
            Self.record("DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Get.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Get.route) }
            Self.record("DocusignEsignatureContracts.API.Diagnostics.Settings.Get.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.Diagnostics.Settings.Get.route) }
            Self.record("DocusignEsignatureContracts.API.Diagnostics.Settings.Update.route", expected: 2) { Benchmark.consume(DocusignEsignatureContracts.API.Diagnostics.Settings.Update.route) }
        }
    }
#endif
