# NotificationTestErrorResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**status** | **str** | FAILED indicates a known failure. UNKNOWN means submission could not be confirmed. |
**error_code** | **str** | Machine-readable failure code |
**message** | **str** | Diagnostic information suitable for a site administrator |
**smtp_response_code** | **int** | Numeric SMTP rejection code when available | [optional]

## Example

```python
from formkiq_client.models.notification_test_error_response import NotificationTestErrorResponse

# TODO update the JSON string below
json = "{}"
# create an instance of NotificationTestErrorResponse from a JSON string
notification_test_error_response_instance = NotificationTestErrorResponse.from_json(json)
# print the JSON string representation of the object
print(NotificationTestErrorResponse.to_json())

# convert the object into a dict
notification_test_error_response_dict = notification_test_error_response_instance.to_dict()
# create an instance of NotificationTestErrorResponse from a dict
notification_test_error_response_from_dict = NotificationTestErrorResponse.from_dict(notification_test_error_response_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
