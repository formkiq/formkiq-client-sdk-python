# UpdateConfigurationRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**branding** | [**BrandingConfig**](BrandingConfig.md) |  | [optional] 
**chat_gpt_api_key** | **str** | ChatGPT Api Key | [optional] 
**max_content_length_bytes** | **str** | Set Maximum Document Content Length in Bytes | [optional] 
**max_documents** | **str** | Set Maximum number of Documents allowed | [optional] 
**max_webhooks** | **str** | Set Maximum number of Webhooks allowed | [optional] 
**notification_email** | **str** | Deprecated. Use notification.email instead. Email address to use for SES notifications. | [optional] 
**notification** | [**NotificationConfig**](NotificationConfig.md) |  | [optional] 
**document** | [**DocumentConfig**](DocumentConfig.md) |  | [optional] 
**ocr** | [**OcrConfig**](OcrConfig.md) |  | [optional] 
**google** | [**GoogleConfig**](GoogleConfig.md) |  | [optional] 
**docusign** | [**DocusignConfig**](DocusignConfig.md) |  | [optional] 
**additional_docusign_accounts** | [**List[AdditionalDocusignConfig]**](AdditionalDocusignConfig.md) | Additional DocuSign accounts available to this site through the accountId query parameter. The docusign configuration remains the default for new envelopes when accountId is omitted. Each entry is self-contained and does not inherit environment, credentials, or callback settings from docusign. Accounts sharing an authorized identity may use the same credentials. Account IDs must be unique across the default and additional accounts. Omit this property or set it to null to leave the additional accounts unchanged; supply an empty array to clear them. Account overrides apply only when accountId is explicitly supplied on a supported request. | [optional]

## Example

```python
from formkiq_client.models.update_configuration_request import UpdateConfigurationRequest

# TODO update the JSON string below
json = "{}"
# create an instance of UpdateConfigurationRequest from a JSON string
update_configuration_request_instance = UpdateConfigurationRequest.from_json(json)
# print the JSON string representation of the object
print(UpdateConfigurationRequest.to_json())

# convert the object into a dict
update_configuration_request_dict = update_configuration_request_instance.to_dict()
# create an instance of UpdateConfigurationRequest from a dict
update_configuration_request_from_dict = UpdateConfigurationRequest.from_dict(update_configuration_request_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


