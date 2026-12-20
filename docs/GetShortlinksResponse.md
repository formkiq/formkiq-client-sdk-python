# GetShortlinksResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**shortlinks** | [**List[Shortlink]**](Shortlink.md) | Short links for the selected site. Empty when no results are available. |
**next** | **str** | Next page of results token. Omitted when no further page is available. | [optional]

## Example

```python
from formkiq_client.models.get_shortlinks_response import GetShortlinksResponse

# TODO update the JSON string below
json = "{}"
# create an instance of GetShortlinksResponse from a JSON string
get_shortlinks_response_instance = GetShortlinksResponse.from_json(json)
# print the JSON string representation of the object
print(GetShortlinksResponse.to_json())

# convert the object into a dict
get_shortlinks_response_dict = get_shortlinks_response_instance.to_dict()
# create an instance of GetShortlinksResponse from a dict
get_shortlinks_response_from_dict = GetShortlinksResponse.from_dict(get_shortlinks_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
