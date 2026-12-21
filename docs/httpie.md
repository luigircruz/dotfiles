# Using httpie

httpie sends requests to APIs from the terminal, like `curl` but with shorter commands and coloured output.

The pattern is `http [method] URL [data]`. Use `http` for servers on your Mac and `https` for real sites. `:3000` is short for `http://localhost:3000`.

## Common requests

```bash
# Get data
http :3000/users
http :3000/users page==2 sort==name

# Send JSON
http POST :3000/users name=Ana age:=30
http PATCH :3000/users/1 name=Ben
http DELETE :3000/users/1
http POST :3000/users < data.json

# Sign in
http -A bearer -a "$TOKEN" :3000/me
http -a user:password :3000/me

# Upload a file
http --form POST :3000/upload photo@photo.jpg
```

If you add data without a method, httpie sends a `POST`.

## Symbols

The symbol between a name and its value decides how it's sent:

| Symbol | Sends | Example |
| --- | --- | --- |
| `=` | Text in the JSON body | `name=Ana` |
| `:=` | A number, true/false or list in the JSON body | `age:=30`, `'tags:=["a","b"]'` |
| `==` | A URL parameter | `page==2` |
| `:` | A header | `X-Test:abc` |
| `@` | A file, with `--form` | `photo@photo.jpg` |

Put quotes around anything with spaces, `?`, `&` or `[ ]`, or zsh will misread it.

## Options

| Option | Action |
| --- | --- |
| `-v` | Show the request as well as the response |
| `-h` | Show only the response headers |
| `-b` | Show only the response body |
| `--offline` | Show the request without sending it |
| `--download` | Save the response to a file |

## Keep a token out of your commands

1. Run this exactly as it is, on its own. Don't put the token in it:

   ```bash
   read -rs "TOKEN?Token: "
   ```

2. When it shows `Token:`, paste the token without `Bearer` and press `Enter`. Nothing appears when you paste.

3. Check that it saved. This prints the token's length, so `0` means it didn't:

   ```bash
   echo ${#TOKEN}
   ```

Then use `"$TOKEN"` in your commands. It lasts until you close the terminal pane.

## Save headers for an API

A session remembers the token and headers for one site, so you don't have to repeat them.

1. Save the token as above, then create a session. This one is named `myapi`. `--offline` saves it without sending a request, but prints the token on the screen:

   ```bash
   https --offline --session=myapi -A bearer -a "$TOKEN" api.example.com \
     Accept:application/vnd.api+json \
     x-client-app:web
   ```

2. Add `--session=myapi` to your requests:

   ```bash
   https --session=myapi api.example.com/v1/addresses 'filter[user-id]==123' sort==-id
   ```

To change a session:

| To do this | Run |
| --- | --- |
| Replace the token | `https --offline --session=myapi -A bearer -a "$TOKEN" api.example.com` |
| Change a header | `https --offline --session=myapi api.example.com x-client-app:mobile` |
| Delete the session | `rm ~/.config/httpie/sessions/api.example.com/myapi.json` |

Good to know:

- Any header you add to a `--session` request is saved too. For a one-off header, use `--session-read-only=myapi` instead.
- URL parameters and `Content-Type` aren't saved, so add them each time.
- A session only works for the site it was created with. The same name on another site starts a new, empty session.
- The token is saved as plain text. To stop other accounts on the Mac from reading it, run `chmod 600 ~/.config/httpie/sessions/api.example.com/myapi.json`.

## Convert a curl command

When you copy a request from the browser as `curl`:

| In `curl` | In httpie |
| --- | --- |
| `-H 'authorization: Bearer abc'` | `-A bearer -a "$TOKEN"` |
| `-H 'accept: application/json'` | `Accept:application/json` |
| `?filter%5Bid%5D=1&sort=-id` | `'filter[id]==1' sort==-id` |
| `-X POST` | `POST` |
| `-d '{"name":"Ana"}'` | `name=Ana` |

You can usually leave out `sec-*`, `priority`, `origin`, `referer`, `user-agent` and `accept-language`, which the browser adds. If the API refuses the request, try adding `Origin` first.
