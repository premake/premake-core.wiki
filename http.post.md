Perforce a HTTP POST request to the specified URL.

```lua
http.post(url, data, { options })
```

### Parameters ###

`url` is the URL to POST to.
`data` is a string containing the data to post.
`options` is a table of options used for this HTTP request.

 * `progress` is a Lua callback function that receives two numeric arguments representing total and current download progress in bytes. 
 * `headers` is a Lua table with HTTP headers to be used on the request.
 * `userpwd` is a username and optional password in the format of username:password which will be used to authenticate the request
 * `username` is the username which will be used to authenticate the request
 * `password` is the password which will be used to authenticate the request
 * `timeout` is the timeout in seconds.
 * `timeoutms` is the timeout in milliseconds.
 * `sslverifyhost` Verify the host name in the SSL certificate. See [CURLOPT_SSL_VERIFYHOST](https://curl.haxx.se/libcurl/c/CURLOPT_SSL_VERIFYHOST.html)
 * `sslverifypeer` Verify the SSL certificate. See [CURLOPT_SSL_VERIFYPEER](https://curl.haxx.se/libcurl/c/CURLOPT_SSL_VERIFYPEER.html)

### Return Values ###

There are three return values.

```lua
resource, result_str, response_code = http.post(url, data, { options })
```

 * `resource` is the content that was retrieved or nil if it could not be retrieved.
 * `result_str` is set to "OK" if successful or contains a description of the failure.
 * `result_code` is the HTTP [result code](http://www.w3.org/Protocols/rfc2616/rfc2616-sec10.html) of the get. 

### Examples ###

```lua
local resource, result_str, response_code = http.post("http://example.com/api.json", "somedata")
```


### Availability ###

Premake 5.0 or later.

### See Also ###

* [http.download](http.download)
* [http.get](http.get)