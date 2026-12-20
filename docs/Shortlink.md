# Shortlink

Short-link management metadata. Stored targetUrl values may be signed and are returned unchanged. Internal download details, database keys, and separate authorization bookkeeping fields are not returned.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**slug** | **str** | Short-link slug. |
**url** | **str** | Short URL used to resolve this link. |
**target_url** | **str** | Stored target URL, returned unchanged even when already signed. Omitted when no target URL is stored. | [optional]
**document** | [**ShortlinkDocumentTarget**](ShortlinkDocumentTarget.md) |  | [optional]
**access** | **str** | Whether redemption is public or requires authentication. |
**inserted_date** | **datetime** | UTC timestamp when the short link was created. |
**expires_at** | **datetime** | UTC expiration timestamp. Omitted when the link has no configured expiration. | [optional]
**max_uses** | **int** | Maximum number of successful redemptions. Omitted when uses are unlimited. | [optional]
**use_count** | **int** | Number of successful redemptions recorded for a usage-limited link. Omitted when no usage counter is maintained. | [optional]

## Example

```python
from formkiq_client.models.shortlink import Shortlink

# TODO update the JSON string below
json = "{}"
# create an instance of Shortlink from a JSON string
shortlink_instance = Shortlink.from_json(json)
# print the JSON string representation of the object
print(Shortlink.to_json())

# convert the object into a dict
shortlink_dict = shortlink_instance.to_dict()
# create an instance of Shortlink from a dict
shortlink_from_dict = Shortlink.from_dict(shortlink_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
