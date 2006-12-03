Date: Sun, 03 Dec 2006 22:09:27 +0100
From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
In-Reply-To: <tkrat.89f4498670395743@s5r6.in-berlin.de>
Message-ID: <20061203210927.136500@gmx.net>
MIME-Version: 1.0
References: <tkrat.a8814bff54aadd4b@s5r6.in-berlin.de>
	<tkrat.7471b430897aceb2@s5r6.in-berlin.de>
	<tkrat.6487940bc9163523@s5r6.in-berlin.de>
	<tkrat.89f4498670395743@s5r6.in-berlin.de>
Subject: Re: [PATCH 4/4] ieee1394: raw1394: some code reformatting
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net


Von: Stefan Richter <stefanr@s5r6.in-berlin.de>

> Remove a few redundant braces and parentheses.
> Change some line wraps and other whitespace.
...
> -	if ((req->req.sendb) == (unsigned long)NULL) {
> -		/* init: set 0 */
> +	if (req->req.sendb == 0)
>  		memset(addr->addr_space_buffer, 0, req->req.length);
> -	} else {
> -		/* init: user -> kernel */
> -		if (copy_from_user
> -		    (addr->addr_space_buffer, int2ptr(req->req.sendb),
> -		     req->req.length)) {
> +	else
> +		if (copy_from_user(addr->addr_space_buffer,
> +				   int2ptr(req->req.sendb), 


IMO removing these braces is no good idea. They can help in avoiding stupid mistakes which can happen if you insert/remove instructions after the condition.
Is there some kernel-wide recommendation for this ?
But only IMHO.

Bye
Alex

-- 
"Ein Herz für Kinder" - Ihre Spende hilft! Aktion: www.deutschlandsegelt.de
Unser Dankeschön: Ihr Name auf dem Segel der 1. deutschen America's Cup-Yacht!



