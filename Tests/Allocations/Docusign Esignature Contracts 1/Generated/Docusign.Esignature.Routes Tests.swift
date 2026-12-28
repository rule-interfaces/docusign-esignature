#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Docusign_Esignature_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DocusignEsignatureContracts1.Accounts.BillingCharges.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingCharges.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingInvoices.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingInvoices.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingInvoices.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingInvoices.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingInvoicesPastDue.Get.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingInvoicesPastDue.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingPayments.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingPayments.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingPayments.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingPayments.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingPayments.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingPayments.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingPlan.CreditCard.Get.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingPlan.CreditCard.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Get.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Update.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingPlan.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingPlan.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BillingPlan.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BillingPlan.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.File.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.File.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.Logos.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.Logos.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.Logos.Update.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.Logos.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.Logos.Delete.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.Logos.Delete.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.Resources.List.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.Resources.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.Resources.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.Resources.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.Resources.Update.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.Resources.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.DeleteAccountIdRequest.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.DeleteAccountIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Brands.DeleteAccountIdBrandId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Brands.DeleteAccountIdBrandId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendBatch.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendBatch.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendBatch.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendBatch.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendBatch.UpdateAccountIdBulkSendBatchIdRequest.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendBatch.UpdateAccountIdBulkSendBatchIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendBatch.UpdateAccountIdBulkSendBatchIdBulkAction.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendBatch.UpdateAccountIdBulkSendBatchIdBulkAction.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendLists.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendLists.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendLists.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendLists.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendLists.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendLists.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendLists.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendLists.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendLists.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendLists.Delete.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendLists.Send.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendLists.Send.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.BulkSendLists.Test.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.BulkSendLists.Test.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.CaptiveRecipients.Delete.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.CaptiveRecipients.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.ChunkedUploads.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.ChunkedUploads.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.ChunkedUploads.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.ChunkedUploads.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.ChunkedUploads.UpdateAccountIdChunkedUploadIdQuery.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.ChunkedUploads.UpdateAccountIdChunkedUploadIdQuery.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.ChunkedUploads.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.ChunkedUploads.Delete.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.ChunkedUploads.UpdateAccountIdChunkedUploadIdChunkedUploadPartSeq.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.ChunkedUploads.UpdateAccountIdChunkedUploadIdChunkedUploadPartSeq.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.All.Users.List.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.All.Users.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Users.List.route", expected: 5) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Users.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.UpdateAccountIdEnvelopeId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.UpdateAccountIdEnvelopeId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.UpdateAccountIdRequest.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue.UpdateAccountIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical.Create.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Failures.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Failures.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Failures.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Failures.Delete.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Logs.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Logs.GetAccountIdQuery.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Logs.DeleteAccountId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Logs.DeleteAccountId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Logs.GetAccountIdLogId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Logs.GetAccountIdLogId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Logs.DeleteAccountIdLogId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Logs.DeleteAccountIdLogId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Oauth.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Oauth.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Oauth.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Oauth.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Oauth.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Oauth.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Oauth.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Oauth.Delete.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Secret.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Secret.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Secret.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Secret.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Secret.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Secret.Delete.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Connect.Delete.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Connect.Delete.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.GetAccountIdQuery.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.GetAccountIdLangCode.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.GetAccountIdLangCode.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Update.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Contacts.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Contacts.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Contacts.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Contacts.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Contacts.DeleteAccountIdRequest.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Contacts.DeleteAccountIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Contacts.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Contacts.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Contacts.DeleteAccountIdContactId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Contacts.DeleteAccountIdContactId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.CustomFields.Get.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.CustomFields.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.CustomFields.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.CustomFields.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.CustomFields.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.CustomFields.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.CustomFields.Delete.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.CustomFields.Delete.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.UpdateAccountIdEnvelopeIdRequest.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.UpdateAccountIdEnvelopeIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.UpdateAccountIdEnvelopeIdAttachmentId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.UpdateAccountIdEnvelopeIdAttachmentId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.HtmlDefinitions.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.HtmlDefinitions.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.PageImage.Get.route", expected: 6) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.PageImage.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.PageImage.Update.route", expected: 6) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.PageImage.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Tabs.Get.route", expected: 6) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Tabs.Get.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Tabs.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Tabs.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Tabs.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Tabs.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Tabs.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Tabs.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Tabs.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Tabs.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.UpdateAccountIdEnvelopeIdRequest.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.UpdateAccountIdEnvelopeIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.UpdateAccountIdEnvelopeIdDocumentId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.UpdateAccountIdEnvelopeIdDocumentId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Documents.ResponsiveHtmlPreview.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.ResponsiveHtmlPreview.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.FormData.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.FormData.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.HtmlDefinitions.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.HtmlDefinitions.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Create.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Update.route", expected: 5) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Delete.route", expected: 5) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Delete.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.GetAccountIdEnvelopeIdRecipientIdQuery.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.GetAccountIdEnvelopeIdRecipientIdQuery.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.GetAccountIdEnvelopeIdRecipientIdLangCode.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.GetAccountIdEnvelopeIdRecipientIdLangCode.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.List.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.UpdateAccountIdEnvelopeIdRecipientId.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.UpdateAccountIdEnvelopeIdRecipientId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.UpdateAccountIdEnvelopeIdRequest.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.UpdateAccountIdEnvelopeIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.InitialsImage.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.InitialsImage.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.InitialsImage.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.InitialsImage.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Signature.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Signature.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Views.IdentityManualReview.Create.route", expected: 6) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Views.IdentityManualReview.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DeleteAccountIdEnvelopeIdRequest.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DeleteAccountIdEnvelopeIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DeleteAccountIdEnvelopeIdRecipientId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DeleteAccountIdEnvelopeIdRecipientId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.IdentityProofToken.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.IdentityProofToken.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Shares.List.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Create.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Create.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Shares.UpdateAccountIdEnvelopeIdRequest.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.UpdateAccountIdEnvelopeIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Shares.DeleteAccountIdEnvelopeIdRequest.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.DeleteAccountIdEnvelopeIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Shares.UpdateAccountIdEnvelopeIdShareId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.UpdateAccountIdEnvelopeIdShareId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Shares.DeleteAccountIdEnvelopeIdShareId.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.DeleteAccountIdEnvelopeIdShareId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.TabsBlob.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.TabsBlob.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.TabsBlob.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.TabsBlob.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Templates.List.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Templates.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Templates.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Templates.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Views.Edit.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Edit.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Views.RecipientPreview.Create.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Views.RecipientPreview.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Views.Shared.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Shared.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.DelayedRouting.Get.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.DelayedRouting.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.DelayedRouting.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.DelayedRouting.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.DelayedRouting.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.DelayedRouting.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Create.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Get.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Get.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Update.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Delete.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Update.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Update.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Delete.route", expected: 5) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Shared.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Shared.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Status.Update.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Status.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.List.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.List.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Create.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Create.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.UpdateAccountIdRequest.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.UpdateAccountIdRequest.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.UpdateAccountIdEnvelopeTransferRuleId.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.UpdateAccountIdEnvelopeTransferRuleId.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Delete.route", expected: 3) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Delete.route)
            }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.List.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.List.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Create.route", expected: 3) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Create.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Get.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Get.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.Update.route", expected: 4) { Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.Update.route) }
            Self.record("DocusignEsignatureContracts1.Accounts.Envelopes.ResponsiveHtmlPreview.route", expected: 4) {
                Benchmark.consume(DocusignEsignatureContracts1.Accounts.Envelopes.ResponsiveHtmlPreview.route)
            }
        }
    }
#endif
