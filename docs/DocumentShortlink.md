# DocumentShortlink

Slug and access mode returned when a short link is created. URL targets use public access and document targets require authentication.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**slug** | **str** | Slug of the issued link. Use it to revoke the link. |
**access** | **str** |  |

## Example

```python
from formkiq_client.models.document_shortlink import DocumentShortlink

# TODO update the JSON string below
json = "{}"
# create an instance of DocumentShortlink from a JSON string
document_shortlink_instance = DocumentShortlink.from_json(json)
# print the JSON string representation of the object
print(DocumentShortlink.to_json())

# convert the object into a dict
document_shortlink_dict = document_shortlink_instance.to_dict()
# create an instance of DocumentShortlink from a dict
document_shortlink_from_dict = DocumentShortlink.from_dict(document_shortlink_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
