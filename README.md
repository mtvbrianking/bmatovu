# bmatovu.com

A one-page static site. Source in `src/`, served from `public/`.

```bash
npm install
npm run build      # public/index.html (CSS inlined) and .gz files
./bin/deploy.sh    # build, upload, check
```

Playpen Sans is cut down to the letters in "Hey, I’m Brian" and "Coming soon". If those words change, fetch it again from
`https://fonts.googleapis.com/css2?family=Playpen+Sans:wght@700&text=...`. Both fonts are under the SIL Open Font License.

## First-time server setup (sudo, on the droplet)

```bash
sudo mkdir -p /var/www/bmatovu/public
sudo chown -R "$USER":www-data /var/www/bmatovu
sudo cp /tmp/bmatovu-security-headers.conf /etc/nginx/snippets/
sudo cp /tmp/bmatovu-bootstrap.conf /etc/nginx/sites-enabled/bmatovu.com
sudo nginx -t && sudo systemctl reload nginx
sudo certbot certonly --nginx --key-type ecdsa --cert-name bmatovu.com -d bmatovu.com -d www.bmatovu.com
sudo cp /tmp/bmatovu.com.conf /etc/nginx/sites-enabled/bmatovu.com
sudo nginx -t && sudo systemctl reload nginx
sudo certbot renew --dry-run --cert-name bmatovu.com
```
