# ShortlinkDocumentTarget

Document identity within the request's selected site, resolved after authentication. Mutually exclusive with targetUrl. An omitted or null versionKey resolves the latest version; a supplied versionKey pins an exact version.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**document_id** | **str** | Document identifier. |
**artifact_id** | **str** | Optional artifact identifier. Omit or set to null to select the parent document. | [optional]
**version_key** | **str** | Optional document version key. Supply a key to resolve that exact version. Omit or set to null to resolve the latest version of the selected document or artifact. | [optional]

## Example

```python
from formkiq_client.models.shortlink_document_target import ShortlinkDocumentTarget

# TODO update the JSON string below
json = "{}"
# create an instance of ShortlinkDocumentTarget from a JSON string
shortlink_document_target_instance = ShortlinkDocumentTarget.from_json(json)
# print the JSON string representation of the object
print(ShortlinkDocumentTarget.to_json())

# convert the object into a dict
shortlink_document_target_dict = shortlink_document_target_instance.to_dict()
# create an instance of ShortlinkDocumentTarget from a dict
shortlink_document_target_from_dict = ShortlinkDocumentTarget.from_dict(shortlink_document_target_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
