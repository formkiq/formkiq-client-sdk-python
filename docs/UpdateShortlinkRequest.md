# UpdateShortlinkRequest

Supply exactly one of targetUrl or document. The selected target fully replaces the previous target; document requires documentId and omitted artifactId or versionKey select the parent document or latest version. The slug and owning site cannot be changed.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**target_url** | **str** | Replacement URL to redirect to anonymously. Mutually exclusive with document. | [optional]
**document** | [**ShortlinkDocumentTarget**](ShortlinkDocumentTarget.md) |  | [optional]

## Example

```python
from formkiq_client.models.update_shortlink_request import UpdateShortlinkRequest

# TODO update the JSON string below
json = "{}"
# create an instance of UpdateShortlinkRequest from a JSON string
update_shortlink_request_instance = UpdateShortlinkRequest.from_json(json)
# print the JSON string representation of the object
print(UpdateShortlinkRequest.to_json())

# convert the object into a dict
update_shortlink_request_dict = update_shortlink_request_instance.to_dict()
# create an instance of UpdateShortlinkRequest from a dict
update_shortlink_request_from_dict = UpdateShortlinkRequest.from_dict(update_shortlink_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
