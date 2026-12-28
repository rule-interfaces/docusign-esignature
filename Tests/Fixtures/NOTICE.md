# Notice

`openapi.json` in this folder is Docusign's description of its eSignature REST API, copied from
`esignature.rest.swagger-v2.1.json` of https://github.com/docusign/OpenAPI-Specifications at commit
`22a381c4e956b7cd18fb61a98590e859225df717` (committed 24 June 2026), which was the newest version of the file
on 28 December 2026. It was copied on that day and was not changed: it is byte-identical to the file at that commit.
It is licensed under the MIT License, the text of which is in `LICENSE`, unchanged from the repository.

## Corrections

The generator reads the description with the corrections of `profile.json`. No correction changes what a call sends
or reads. The description was not compared with the code of Docusign's SDKs or server.

| Correction | Reason |
|---|---|
| `servers` is `https://{server}.docusign.net/restapi` | an account lives on the server of its region, given as its `base_uri` |
| `x-place` on every path below `/v2.1` | the calls are named without the version |
| `x-lists` on the paths that answer a collection | those calls are named `list` |

The profile also names steps (`account`, `envelope`), calls every `PUT` `update`, and renames two types.
