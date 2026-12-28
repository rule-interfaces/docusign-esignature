# docusign-esignature

An unofficial interface for the Docusign API. Not affiliated with or endorsed by Docusign.

DocuSign's eSignature REST API in Swift. Unofficial, not affiliated with DocuSign.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/docusign-esignature", branch: "main")`
- `.product(name: "Docusign Esignature", package: "docusign-esignature")`
- `.product(name: "Docusign Esignature HTTP Client", package: "docusign-esignature")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Docusign Esignature Test Support", package: "docusign-esignature")`

## Products

- `Docusign Esignature` (library)
- `Docusign Esignature HTTP Client` (library)
- `Docusign Esignature Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `DocusignEsignatureContracts.API.Accounts`

- `create(_:)`: `POST /restapi/v2.1/accounts`
- `get(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}`
- `delete(accountId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}`

### `DocusignEsignatureContracts.API.BillingPlans`

- `list()`: `GET /restapi/v2.1/billing_plans`
- `get(billingPlanId:)`: `GET /restapi/v2.1/billing_plans/{billingPlanId}`

### `DocusignEsignatureContracts.API.CurrentUser.Notary`

- `get(_:)`: `GET /restapi/v2.1/current_user/notary`
- `create(_:)`: `POST /restapi/v2.1/current_user/notary`
- `update(_:)`: `PUT /restapi/v2.1/current_user/notary`

### `DocusignEsignatureContracts.API.CurrentUser.Notary.Journals`

- `list(_:)`: `GET /restapi/v2.1/current_user/notary/journals`

### `DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions`

- `list()`: `GET /restapi/v2.1/current_user/notary/jurisdictions`
- `create(_:)`: `POST /restapi/v2.1/current_user/notary/jurisdictions`
- `get(jurisdictionId:)`: `GET /restapi/v2.1/current_user/notary/jurisdictions/{jurisdictionId}`
- `update(jurisdictionId:_:)`: `PUT /restapi/v2.1/current_user/notary/jurisdictions/{jurisdictionId}`
- `delete(jurisdictionId:)`: `DELETE /restapi/v2.1/current_user/notary/jurisdictions/{jurisdictionId}`

### `DocusignEsignatureContracts.API.CurrentUser.PasswordRules`

- `get()`: `GET /restapi/v2.1/current_user/password_rules`

### `DocusignEsignatureContracts.API.Diagnostics.RequestLogs`

- `list(_:)`: `GET /restapi/v2.1/diagnostics/request_logs`
- `delete()`: `DELETE /restapi/v2.1/diagnostics/request_logs`
- `get(requestLogId:)`: `GET /restapi/v2.1/diagnostics/request_logs/{requestLogId}`

### `DocusignEsignatureContracts.API.Diagnostics.Settings`

- `get()`: `GET /restapi/v2.1/diagnostics/settings`
- `update(_:)`: `PUT /restapi/v2.1/diagnostics/settings`

### `DocusignEsignatureContracts.API.Resources`

- `get()`: `GET /restapi/v2.1`

### `DocusignEsignatureContracts.API.ServiceInformation`

- `get()`: `GET /restapi/service_information`

### `DocusignEsignatureContracts1.Accounts.BillingCharges`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/billing_charges`

### `DocusignEsignatureContracts1.Accounts.BillingInvoices`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/billing_invoices`
- `get(accountId:invoiceId:)`: `GET /restapi/v2.1/accounts/{accountId}/billing_invoices/{invoiceId}`

### `DocusignEsignatureContracts1.Accounts.BillingInvoicesPastDue`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/billing_invoices_past_due`

### `DocusignEsignatureContracts1.Accounts.BillingPayments`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/billing_payments`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/billing_payments`
- `get(accountId:paymentId:)`: `GET /restapi/v2.1/accounts/{accountId}/billing_payments/{paymentId}`

### `DocusignEsignatureContracts1.Accounts.BillingPlan`

- `get(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/billing_plan`
- `update(accountId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/billing_plan`

### `DocusignEsignatureContracts1.Accounts.BillingPlan.CreditCard`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/billing_plan/credit_card`

### `DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/billing_plan/downgrade`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/billing_plan/downgrade`

### `DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes`

- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/billing_plan/purchased_envelopes`

### `DocusignEsignatureContracts1.Accounts.Brands`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/brands`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/brands`
- `delete(accountId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/brands`
- `get(accountId:brandId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/brands/{brandId}`
- `update(accountId:brandId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/brands/{brandId}`
- `delete(accountId:brandId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/brands/{brandId}`

### `DocusignEsignatureContracts1.Accounts.Brands.File`

- `get(accountId:brandId:)`: `GET /restapi/v2.1/accounts/{accountId}/brands/{brandId}/file`

### `DocusignEsignatureContracts1.Accounts.Brands.Logos`

- `get(accountId:brandId:logoType:)`: `GET /restapi/v2.1/accounts/{accountId}/brands/{brandId}/logos/{logoType}`
- `update(accountId:brandId:logoType:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/brands/{brandId}/logos/{logoType}`
- `delete(accountId:brandId:logoType:)`: `DELETE /restapi/v2.1/accounts/{accountId}/brands/{brandId}/logos/{logoType}`

### `DocusignEsignatureContracts1.Accounts.Brands.Resources`

- `list(accountId:brandId:)`: `GET /restapi/v2.1/accounts/{accountId}/brands/{brandId}/resources`
- `get(accountId:brandId:resourceContentType:_:)`: `GET /restapi/v2.1/accounts/{accountId}/brands/{brandId}/resources/{resourceContentType}`
- `update(accountId:brandId:resourceContentType:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/brands/{brandId}/resources/{resourceContentType}`

### `DocusignEsignatureContracts1.Accounts.BulkSendBatch`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/bulk_send_batch`
- `get(accountId:bulkSendBatchId:)`: `GET /restapi/v2.1/accounts/{accountId}/bulk_send_batch/{bulkSendBatchId}`
- `update(accountId:bulkSendBatchId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/bulk_send_batch/{bulkSendBatchId}`
- `update(accountId:bulkSendBatchId:bulkAction:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/bulk_send_batch/{bulkSendBatchId}/{bulkAction}`

### `DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes`

- `list(accountId:bulkSendBatchId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/bulk_send_batch/{bulkSendBatchId}/envelopes`

### `DocusignEsignatureContracts1.Accounts.BulkSendLists`

- `list(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/bulk_send_lists`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/bulk_send_lists`
- `get(accountId:bulkSendListId:)`: `GET /restapi/v2.1/accounts/{accountId}/bulk_send_lists/{bulkSendListId}`
- `update(accountId:bulkSendListId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/bulk_send_lists/{bulkSendListId}`
- `delete(accountId:bulkSendListId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/bulk_send_lists/{bulkSendListId}`
- `send(accountId:bulkSendListId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/bulk_send_lists/{bulkSendListId}/send`
- `test(accountId:bulkSendListId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/bulk_send_lists/{bulkSendListId}/test`

### `DocusignEsignatureContracts1.Accounts.CaptiveRecipients`

- `delete(accountId:recipientPart:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/captive_recipients/{recipientPart}`

### `DocusignEsignatureContracts1.Accounts.ChunkedUploads`

- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/chunked_uploads`
- `get(accountId:chunkedUploadId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/chunked_uploads/{chunkedUploadId}`
- `update(accountId:chunkedUploadId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/chunked_uploads/{chunkedUploadId}`
- `delete(accountId:chunkedUploadId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/chunked_uploads/{chunkedUploadId}`
- `update(accountId:chunkedUploadId:chunkedUploadPartSeq:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/chunked_uploads/{chunkedUploadId}/{chunkedUploadPartSeq}`

### `DocusignEsignatureContracts1.Accounts.Connect`

- `list(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/connect`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/connect`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/connect`
- `get(accountId:connectId:)`: `GET /restapi/v2.1/accounts/{accountId}/connect/{connectId}`
- `delete(accountId:connectId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/connect/{connectId}`

### `DocusignEsignatureContracts1.Accounts.Connect.All.Users`

- `list(accountId:connectId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/connect/{connectId}/all/users`

### `DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical`

- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/connect/envelopes/publish/historical`

### `DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue`

- `update(accountId:envelopeId:)`: `PUT /restapi/v2.1/accounts/{accountId}/connect/envelopes/{envelopeId}/retry_queue`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/connect/envelopes/retry_queue`

### `DocusignEsignatureContracts1.Accounts.Connect.Failures`

- `get(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/connect/failures`
- `delete(accountId:failureId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/connect/failures/{failureId}`

### `DocusignEsignatureContracts1.Accounts.Connect.Logs`

- `get(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/connect/logs`
- `delete(accountId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/connect/logs`
- `get(accountId:logId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/connect/logs/{logId}`
- `delete(accountId:logId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/connect/logs/{logId}`

### `DocusignEsignatureContracts1.Accounts.Connect.Oauth`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/connect/oauth`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/connect/oauth`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/connect/oauth`
- `delete(accountId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/connect/oauth`

### `DocusignEsignatureContracts1.Accounts.Connect.Secret`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/connect/secret`
- `create(accountId:)`: `POST /restapi/v2.1/accounts/{accountId}/connect/secret`
- `delete(accountId:keyId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/connect/secret/{keyId}`

### `DocusignEsignatureContracts1.Accounts.Connect.Users`

- `list(accountId:connectId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/connect/{connectId}/users`

### `DocusignEsignatureContracts1.Accounts.ConsumerDisclosure`

- `get(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/consumer_disclosure`
- `get(accountId:langCode:)`: `GET /restapi/v2.1/accounts/{accountId}/consumer_disclosure/{langCode}`
- `update(accountId:langCode:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/consumer_disclosure/{langCode}`

### `DocusignEsignatureContracts1.Accounts.Contacts`

- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/contacts`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/contacts`
- `delete(accountId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/contacts`
- `get(accountId:contactId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/contacts/{contactId}`
- `delete(accountId:contactId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/contacts/{contactId}`

### `DocusignEsignatureContracts1.Accounts.CustomFields`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/custom_fields`
- `create(accountId:_:_:)`: `POST /restapi/v2.1/accounts/{accountId}/custom_fields`
- `update(accountId:customFieldId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/custom_fields/{customFieldId}`
- `delete(accountId:customFieldId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/custom_fields/{customFieldId}`

### `DocusignEsignatureContracts1.Accounts.Envelopes`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes`
- `create(accountId:_:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes`
- `get(accountId:envelopeId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}`
- `update(accountId:envelopeId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}`
- `responsiveHtmlPreview(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/responsive_html_preview`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Attachments`

- `list(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/attachments`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/attachments`
- `delete(accountId:envelopeId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/attachments`
- `get(accountId:envelopeId:attachmentId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/attachments/{attachmentId}`
- `update(accountId:envelopeId:attachmentId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/attachments/{attachmentId}`

### `DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents`

- `list(accountId:envelopeId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/audit_events`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript`

- `get(accountId:envelopeId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/comments/transcript`

### `DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields`

- `get(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/custom_fields`
- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/custom_fields`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/custom_fields`
- `delete(accountId:envelopeId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/custom_fields`

### `DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields`

- `get(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/docGenFormFields`
- `update(accountId:envelopeId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/docGenFormFields`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Documents`

- `list(accountId:envelopeId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents`
- `delete(accountId:envelopeId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents`
- `get(accountId:envelopeId:documentId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}`
- `update(accountId:envelopeId:documentId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}`
- `responsiveHtmlPreview(accountId:envelopeId:documentId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/responsive_html_preview`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields`

- `list(accountId:envelopeId:documentId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/fields`
- `create(accountId:envelopeId:documentId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/fields`
- `update(accountId:envelopeId:documentId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/fields`
- `delete(accountId:envelopeId:documentId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/fields`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Documents.HtmlDefinitions`

- `list(accountId:envelopeId:documentId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/html_definitions`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages`

- `list(accountId:envelopeId:documentId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/pages`
- `delete(accountId:envelopeId:documentId:pageNumber:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/pages/{pageNumber}`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.PageImage`

- `get(accountId:envelopeId:documentId:pageNumber:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/pages/{pageNumber}/page_image`
- `update(accountId:envelopeId:documentId:pageNumber:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/pages/{pageNumber}/page_image`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Tabs`

- `get(accountId:envelopeId:documentId:pageNumber:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/pages/{pageNumber}/tabs`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Tabs`

- `get(accountId:envelopeId:documentId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/tabs`
- `create(accountId:envelopeId:documentId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/tabs`
- `update(accountId:envelopeId:documentId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/tabs`
- `delete(accountId:envelopeId:documentId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/tabs`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates`

- `list(accountId:envelopeId:documentId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/templates`
- `create(accountId:envelopeId:documentId:_:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/templates`
- `delete(accountId:envelopeId:documentId:templateId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/documents/{documentId}/templates/{templateId}`

### `DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings`

- `get(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/email_settings`
- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/email_settings`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/email_settings`
- `delete(accountId:envelopeId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/email_settings`

### `DocusignEsignatureContracts1.Accounts.Envelopes.FormData`

- `get(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/form_data`

### `DocusignEsignatureContracts1.Accounts.Envelopes.HtmlDefinitions`

- `list(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/html_definitions`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Lock`

- `get(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/lock`
- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/lock`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/lock`
- `delete(accountId:envelopeId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/lock`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Notification`

- `get(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/notification`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/notification`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Recipients`

- `get(accountId:envelopeId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients`
- `create(accountId:envelopeId:_:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients`
- `update(accountId:envelopeId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients`
- `delete(accountId:envelopeId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients`
- `delete(accountId:envelopeId:recipientId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}`
- `identityProofToken(accountId:envelopeId:recipientId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/identity_proof_token`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure`

- `get(accountId:envelopeId:recipientId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/consumer_disclosure`
- `get(accountId:envelopeId:recipientId:langCode:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/consumer_disclosure/{langCode}`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility`

- `list(accountId:envelopeId:recipientId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/document_visibility`
- `update(accountId:envelopeId:recipientId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/document_visibility`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/document_visibility`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.InitialsImage`

- `get(accountId:envelopeId:recipientId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/initials_image`
- `update(accountId:envelopeId:recipientId:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/initials_image`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Signature`

- `get(accountId:envelopeId:recipientId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/signature`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage`

- `get(accountId:envelopeId:recipientId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/signature_image`
- `update(accountId:envelopeId:recipientId:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/signature_image`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs`

- `get(accountId:envelopeId:recipientId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/tabs`
- `create(accountId:envelopeId:recipientId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/tabs`
- `update(accountId:envelopeId:recipientId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/tabs`
- `delete(accountId:envelopeId:recipientId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/tabs`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Views.IdentityManualReview`

- `create(accountId:envelopeId:recipientId:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/recipients/{recipientId}/views/identity_manual_review`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Shared`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/shared`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Shares`

- `list(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/shares`
- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/shares`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/shares`
- `delete(accountId:envelopeId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/shares`
- `get(accountId:envelopeId:shareId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/shares/{shareId}`
- `update(accountId:envelopeId:shareId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/shares/{shareId}`
- `delete(accountId:envelopeId:shareId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/shares/{shareId}`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Status`

- `update(accountId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/status`

### `DocusignEsignatureContracts1.Accounts.Envelopes.TabsBlob`

- `get(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/tabs_blob`
- `update(accountId:envelopeId:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/tabs_blob`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Templates`

- `list(accountId:envelopeId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/templates`
- `create(accountId:envelopeId:_:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/templates`

### `DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/transfer_rules`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/transfer_rules`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/transfer_rules`
- `update(accountId:envelopeTransferRuleId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/transfer_rules/{envelopeTransferRuleId}`
- `delete(accountId:envelopeTransferRuleId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/transfer_rules/{envelopeTransferRuleId}`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct`

- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/views/correct`
- `delete(accountId:envelopeId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/views/correct`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Views.Edit`

- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/views/edit`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient`

- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/views/recipient`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Views.RecipientPreview`

- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/views/recipient_preview`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender`

- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/views/sender`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Views.Shared`

- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/views/shared`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Workflow`

- `get(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow`
- `delete(accountId:envelopeId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.ScheduledSending`

- `get(accountId:envelopeId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/scheduledSending`
- `update(accountId:envelopeId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/scheduledSending`
- `delete(accountId:envelopeId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/scheduledSending`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps`

- `create(accountId:envelopeId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/steps`
- `get(accountId:envelopeId:workflowStepId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/steps/{workflowStepId}`
- `update(accountId:envelopeId:workflowStepId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/steps/{workflowStepId}`
- `delete(accountId:envelopeId:workflowStepId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/steps/{workflowStepId}`

### `DocusignEsignatureContracts1.Accounts.Envelopes.Workflow.Steps.DelayedRouting`

- `get(accountId:envelopeId:workflowStepId:)`: `GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/steps/{workflowStepId}/delayedRouting`
- `update(accountId:envelopeId:workflowStepId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/steps/{workflowStepId}/delayedRouting`
- `delete(accountId:envelopeId:workflowStepId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/workflow/steps/{workflowStepId}/delayedRouting`

### `DocusignEsignatureContracts2.Accounts.FavoriteTemplates`

- `list(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/favorite_templates`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/favorite_templates`
- `delete(accountId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/favorite_templates`

### `DocusignEsignatureContracts2.Accounts.Folders`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/folders`
- `get(accountId:folderId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/folders/{folderId}`
- `update(accountId:folderId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/folders/{folderId}`

### `DocusignEsignatureContracts2.Accounts.Groups`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/groups`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/groups`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/groups`
- `delete(accountId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/groups`

### `DocusignEsignatureContracts2.Accounts.Groups.Brands`

- `list(accountId:groupId:)`: `GET /restapi/v2.1/accounts/{accountId}/groups/{groupId}/brands`
- `update(accountId:groupId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/groups/{groupId}/brands`
- `delete(accountId:groupId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/groups/{groupId}/brands`

### `DocusignEsignatureContracts2.Accounts.Groups.Users`

- `list(accountId:groupId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/groups/{groupId}/users`
- `update(accountId:groupId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/groups/{groupId}/users`
- `delete(accountId:groupId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/groups/{groupId}/users`

### `DocusignEsignatureContracts2.Accounts.IdentityVerification`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/identity_verification`

### `DocusignEsignatureContracts2.Accounts.PaymentGatewayAccounts`

- `list(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/payment_gateway_accounts`

### `DocusignEsignatureContracts2.Accounts.PermissionProfiles`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/permission_profiles`
- `create(accountId:_:_:)`: `POST /restapi/v2.1/accounts/{accountId}/permission_profiles`
- `get(accountId:permissionProfileId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/permission_profiles/{permissionProfileId}`
- `update(accountId:permissionProfileId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/permission_profiles/{permissionProfileId}`
- `delete(accountId:permissionProfileId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/permission_profiles/{permissionProfileId}`

### `DocusignEsignatureContracts2.Accounts.Powerforms`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/powerforms`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/powerforms`
- `delete(accountId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/powerforms`
- `get(accountId:powerFormId:)`: `GET /restapi/v2.1/accounts/{accountId}/powerforms/{powerFormId}`
- `update(accountId:powerFormId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/powerforms/{powerFormId}`
- `delete(accountId:powerFormId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/powerforms/{powerFormId}`

### `DocusignEsignatureContracts2.Accounts.Powerforms.FormData`

- `list(accountId:powerFormId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/powerforms/{powerFormId}/form_data`

### `DocusignEsignatureContracts2.Accounts.Powerforms.Senders`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/powerforms/senders`

### `DocusignEsignatureContracts2.Accounts.Seals`

- `list(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/seals`

### `DocusignEsignatureContracts2.Accounts.SearchFolders`

- `get(accountId:searchFolderId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/search_folders/{searchFolderId}`

### `DocusignEsignatureContracts2.Accounts.Settings`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/settings`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/settings`

### `DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/settings/bcc_email_archives`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/settings/bcc_email_archives`
- `get(accountId:bccEmailArchiveId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/settings/bcc_email_archives/{bccEmailArchiveId}`
- `delete(accountId:bccEmailArchiveId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/settings/bcc_email_archives/{bccEmailArchiveId}`

### `DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/settings/enote_configuration`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/settings/enote_configuration`
- `delete(accountId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/settings/enote_configuration`

### `DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/settings/envelope_purge_configuration`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/settings/envelope_purge_configuration`

### `DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/settings/notification_defaults`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/settings/notification_defaults`

### `DocusignEsignatureContracts2.Accounts.Settings.PasswordRules`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/settings/password_rules`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/settings/password_rules`

### `DocusignEsignatureContracts2.Accounts.Settings.Tabs`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/settings/tabs`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/settings/tabs`

### `DocusignEsignatureContracts2.Accounts.SharedAccess`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/shared_access`
- `update(accountId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/shared_access`

### `DocusignEsignatureContracts2.Accounts.SignatureProviders`

- `list(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/signatureProviders`

### `DocusignEsignatureContracts2.Accounts.Signatures`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/signatures`
- `create(accountId:_:_:)`: `POST /restapi/v2.1/accounts/{accountId}/signatures`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/signatures`
- `get(accountId:signatureId:)`: `GET /restapi/v2.1/accounts/{accountId}/signatures/{signatureId}`
- `update(accountId:signatureId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/signatures/{signatureId}`
- `delete(accountId:signatureId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/signatures/{signatureId}`
- `get(accountId:signatureId:imageType:_:)`: `GET /restapi/v2.1/accounts/{accountId}/signatures/{signatureId}/{imageType}`
- `update(accountId:signatureId:imageType:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/signatures/{signatureId}/{imageType}`
- `delete(accountId:signatureId:imageType:)`: `DELETE /restapi/v2.1/accounts/{accountId}/signatures/{signatureId}/{imageType}`

### `DocusignEsignatureContracts2.Accounts.SigningGroups`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/signing_groups`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/signing_groups`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/signing_groups`
- `delete(accountId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/signing_groups`
- `get(accountId:signingGroupId:)`: `GET /restapi/v2.1/accounts/{accountId}/signing_groups/{signingGroupId}`
- `update(accountId:signingGroupId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/signing_groups/{signingGroupId}`

### `DocusignEsignatureContracts2.Accounts.SigningGroups.Users`

- `list(accountId:signingGroupId:)`: `GET /restapi/v2.1/accounts/{accountId}/signing_groups/{signingGroupId}/users`
- `update(accountId:signingGroupId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/signing_groups/{signingGroupId}/users`
- `delete(accountId:signingGroupId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/signing_groups/{signingGroupId}/users`

### `DocusignEsignatureContracts2.Accounts.SupportedLanguages`

- `list(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/supported_languages`

### `DocusignEsignatureContracts2.Accounts.TabDefinitions`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/tab_definitions`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/tab_definitions`
- `get(accountId:customTabId:)`: `GET /restapi/v2.1/accounts/{accountId}/tab_definitions/{customTabId}`
- `update(accountId:customTabId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/tab_definitions/{customTabId}`
- `delete(accountId:customTabId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/tab_definitions/{customTabId}`

### `DocusignEsignatureContracts2.Accounts.Templates`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/templates`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates`
- `get(accountId:templateId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}`
- `update(accountId:templateId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}`
- `update(accountId:templateId:templatePart:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/{templatePart}`
- `delete(accountId:templateId:templatePart:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/{templatePart}`
- `responsiveHtmlPreview(accountId:templateId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/responsive_html_preview`

### `DocusignEsignatureContracts2.Accounts.Templates.AutoMatch`

- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/auto_match`

### `DocusignEsignatureContracts2.Accounts.Templates.CustomFields`

- `get(accountId:templateId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/custom_fields`
- `create(accountId:templateId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/custom_fields`
- `update(accountId:templateId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/custom_fields`
- `delete(accountId:templateId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/custom_fields`

### `DocusignEsignatureContracts2.Accounts.Templates.Documents`

- `list(accountId:templateId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents`
- `update(accountId:templateId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents`
- `delete(accountId:templateId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents`
- `get(accountId:templateId:documentId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}`
- `update(accountId:templateId:documentId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}`
- `responsiveHtmlPreview(accountId:templateId:documentId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/responsive_html_preview`

### `DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields`

- `list(accountId:templateId:documentId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/fields`
- `create(accountId:templateId:documentId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/fields`
- `update(accountId:templateId:documentId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/fields`
- `delete(accountId:templateId:documentId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/fields`

### `DocusignEsignatureContracts2.Accounts.Templates.Documents.HtmlDefinitions`

- `list(accountId:templateId:documentId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/html_definitions`

### `DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages`

- `list(accountId:templateId:documentId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/pages`
- `delete(accountId:templateId:documentId:pageNumber:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/pages/{pageNumber}`

### `DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage`

- `get(accountId:templateId:documentId:pageNumber:_:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/pages/{pageNumber}/page_image`
- `update(accountId:templateId:documentId:pageNumber:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/pages/{pageNumber}/page_image`

### `DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Tabs`

- `get(accountId:templateId:documentId:pageNumber:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/pages/{pageNumber}/tabs`

### `DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs`

- `get(accountId:templateId:documentId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/tabs`
- `create(accountId:templateId:documentId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/tabs`
- `update(accountId:templateId:documentId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/tabs`
- `delete(accountId:templateId:documentId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/documents/{documentId}/tabs`

### `DocusignEsignatureContracts2.Accounts.Templates.HtmlDefinitions`

- `list(accountId:templateId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/html_definitions`

### `DocusignEsignatureContracts2.Accounts.Templates.Lock`

- `get(accountId:templateId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/lock`
- `create(accountId:templateId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/lock`
- `update(accountId:templateId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/lock`
- `delete(accountId:templateId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/lock`

### `DocusignEsignatureContracts2.Accounts.Templates.Notification`

- `get(accountId:templateId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/notification`
- `update(accountId:templateId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/notification`

### `DocusignEsignatureContracts2.Accounts.Templates.Recipients`

- `get(accountId:templateId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients`
- `create(accountId:templateId:_:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients`
- `update(accountId:templateId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients`
- `delete(accountId:templateId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients`
- `delete(accountId:templateId:recipientId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients/{recipientId}`

### `DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility`

- `list(accountId:templateId:recipientId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients/{recipientId}/document_visibility`
- `update(accountId:templateId:recipientId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients/{recipientId}/document_visibility`
- `update(accountId:templateId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients/document_visibility`

### `DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs`

- `get(accountId:templateId:recipientId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients/{recipientId}/tabs`
- `create(accountId:templateId:recipientId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients/{recipientId}/tabs`
- `update(accountId:templateId:recipientId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients/{recipientId}/tabs`
- `delete(accountId:templateId:recipientId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/recipients/{recipientId}/tabs`

### `DocusignEsignatureContracts2.Accounts.Templates.Views.Edit`

- `create(accountId:templateId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/views/edit`

### `DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview`

- `create(accountId:templateId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/views/recipient_preview`

### `DocusignEsignatureContracts2.Accounts.Templates.Workflow`

- `get(accountId:templateId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow`
- `update(accountId:templateId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow`
- `delete(accountId:templateId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow`

### `DocusignEsignatureContracts2.Accounts.Templates.Workflow.ScheduledSending`

- `get(accountId:templateId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/scheduledSending`
- `update(accountId:templateId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/scheduledSending`
- `delete(accountId:templateId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/scheduledSending`

### `DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps`

- `create(accountId:templateId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/steps`
- `get(accountId:templateId:workflowStepId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/steps/{workflowStepId}`
- `update(accountId:templateId:workflowStepId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/steps/{workflowStepId}`
- `delete(accountId:templateId:workflowStepId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/steps/{workflowStepId}`

### `DocusignEsignatureContracts2.Accounts.Templates.Workflow.Steps.DelayedRouting`

- `get(accountId:templateId:workflowStepId:)`: `GET /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/steps/{workflowStepId}/delayedRouting`
- `update(accountId:templateId:workflowStepId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/steps/{workflowStepId}/delayedRouting`
- `delete(accountId:templateId:workflowStepId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/templates/{templateId}/workflow/steps/{workflowStepId}/delayedRouting`

### `DocusignEsignatureContracts3.Accounts.Provisioning`

- `get()`: `GET /restapi/v2.1/accounts/provisioning`

### `DocusignEsignatureContracts3.Accounts.UnsupportedFileTypes`

- `list(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/unsupported_file_types`

### `DocusignEsignatureContracts3.Accounts.Users`

- `list(accountId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/users`
- `update(accountId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/users`
- `delete(accountId:_:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/users`
- `get(accountId:userId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}`
- `update(accountId:userId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/users/{userId}`

### `DocusignEsignatureContracts3.Accounts.Users.Authorization`

- `create(accountId:userId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/users/{userId}/authorization`
- `get(accountId:userId:authorizationId:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/authorization/{authorizationId}`
- `update(accountId:userId:authorizationId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/users/{userId}/authorization/{authorizationId}`
- `delete(accountId:userId:authorizationId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/users/{userId}/authorization/{authorizationId}`

### `DocusignEsignatureContracts3.Accounts.Users.Authorizations`

- `list(accountId:userId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/authorizations`
- `create(accountId:userId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/users/{userId}/authorizations`
- `delete(accountId:userId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/users/{userId}/authorizations`

### `DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent`

- `list(accountId:userId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/authorizations/agent`

### `DocusignEsignatureContracts3.Accounts.Users.CloudStorage`

- `list(accountId:userId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/cloud_storage`
- `create(accountId:userId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/users/{userId}/cloud_storage`
- `delete(accountId:userId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/users/{userId}/cloud_storage`
- `get(accountId:userId:serviceId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/cloud_storage/{serviceId}`
- `delete(accountId:userId:serviceId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/users/{userId}/cloud_storage/{serviceId}`

### `DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders`

- `list(accountId:userId:serviceId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/cloud_storage/{serviceId}/folders`
- `get(accountId:userId:serviceId:folderId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/cloud_storage/{serviceId}/folders/{folderId}`

### `DocusignEsignatureContracts3.Accounts.Users.CustomSettings`

- `list(accountId:userId:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/custom_settings`
- `update(accountId:userId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/users/{userId}/custom_settings`
- `delete(accountId:userId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/users/{userId}/custom_settings`

### `DocusignEsignatureContracts3.Accounts.Users.Profile`

- `get(accountId:userId:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/profile`
- `update(accountId:userId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/users/{userId}/profile`

### `DocusignEsignatureContracts3.Accounts.Users.Profile.Image`

- `get(accountId:userId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/profile/image`
- `update(accountId:userId:)`: `PUT /restapi/v2.1/accounts/{accountId}/users/{userId}/profile/image`
- `delete(accountId:userId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/users/{userId}/profile/image`

### `DocusignEsignatureContracts3.Accounts.Users.Settings`

- `get(accountId:userId:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/settings`
- `update(accountId:userId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/users/{userId}/settings`

### `DocusignEsignatureContracts3.Accounts.Users.Signatures`

- `list(accountId:userId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/signatures`
- `create(accountId:userId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/users/{userId}/signatures`
- `update(accountId:userId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/users/{userId}/signatures`
- `get(accountId:userId:signatureId:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/signatures/{signatureId}`
- `update(accountId:userId:signatureId:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/users/{userId}/signatures/{signatureId}`
- `delete(accountId:userId:signatureId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/users/{userId}/signatures/{signatureId}`
- `get(accountId:userId:signatureId:imageType:_:)`: `GET /restapi/v2.1/accounts/{accountId}/users/{userId}/signatures/{signatureId}/{imageType}`
- `update(accountId:userId:signatureId:imageType:_:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/users/{userId}/signatures/{signatureId}/{imageType}`
- `delete(accountId:userId:signatureId:imageType:)`: `DELETE /restapi/v2.1/accounts/{accountId}/users/{userId}/signatures/{signatureId}/{imageType}`

### `DocusignEsignatureContracts3.Accounts.Views.Console`

- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/views/console`

### `DocusignEsignatureContracts3.Accounts.Watermark`

- `get(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/watermark`
- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/watermark`

### `DocusignEsignatureContracts3.Accounts.Watermark.Preview`

- `update(accountId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/watermark/preview`

### `DocusignEsignatureContracts3.Accounts.Workspaces`

- `list(accountId:)`: `GET /restapi/v2.1/accounts/{accountId}/workspaces`
- `create(accountId:_:)`: `POST /restapi/v2.1/accounts/{accountId}/workspaces`
- `get(accountId:workspaceId:)`: `GET /restapi/v2.1/accounts/{accountId}/workspaces/{workspaceId}`
- `update(accountId:workspaceId:_:)`: `PUT /restapi/v2.1/accounts/{accountId}/workspaces/{workspaceId}`
- `delete(accountId:workspaceId:)`: `DELETE /restapi/v2.1/accounts/{accountId}/workspaces/{workspaceId}`

### `DocusignEsignatureContracts3.Accounts.Workspaces.Folders`

- `get(accountId:workspaceId:folderId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/workspaces/{workspaceId}/folders/{folderId}`
- `delete(accountId:workspaceId:folderId:_:)`: `DELETE /restapi/v2.1/accounts/{accountId}/workspaces/{workspaceId}/folders/{folderId}`

### `DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files`

- `create(accountId:workspaceId:folderId:)`: `POST /restapi/v2.1/accounts/{accountId}/workspaces/{workspaceId}/folders/{folderId}/files`
- `get(accountId:workspaceId:folderId:fileId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/workspaces/{workspaceId}/folders/{folderId}/files/{fileId}`
- `update(accountId:workspaceId:folderId:fileId:)`: `PUT /restapi/v2.1/accounts/{accountId}/workspaces/{workspaceId}/folders/{folderId}/files/{fileId}`

### `DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages`

- `list(accountId:workspaceId:folderId:fileId:_:)`: `GET /restapi/v2.1/accounts/{accountId}/workspaces/{workspaceId}/folders/{folderId}/files/{fileId}/pages`

## Laws

- `Docusign.Esignature.API.Laws.reads(_:)`

## Left out

- Docusign's other APIs: Admin, Rooms, Click, Monitor, Maestro, Web Forms, Navigator, Workspaces, Workflow Builder, Connected Fields and Agreement Manager. This package holds the eSignature REST API alone.
- Signing in: the OAuth grants (authorization code, JWT) and the `userinfo` call that names the account and its `base_uri` stand on Docusign's authentication server, not in this description. The client takes an access token and the address.
- The events Docusign Connect sends to a server of yours, and the check of their signature.

## Notice

Unofficial. Not affiliated with or endorsed by Docusign, Inc. Docusign is a trademark of Docusign, Inc.

The description in `Tests/Fixtures` keeps its own licence, the MIT License of Docusign, Inc.; our AGPL and commercial licence cover only what we add. `Tests/Fixtures/NOTICE.md` names its origin.
