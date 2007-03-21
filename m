Message-ID: <4601598C.4010504@s5r6.in-berlin.de>
Date: Wed, 21 Mar 2007 17:13:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] Add sysfs attributes for config rom directory values.
References: <11744387151719-git-send-email-krh@redhat.com>
	<11744387203833-git-send-email-krh@redhat.com>
In-Reply-To: <11744387203833-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> +static ssize_t
> +show_text_leaf(struct device *dev, struct device_attribute *dattr, char *buf)
...
> +	b = buf;
> +	end = &block[length + 1];
> +	for (p = &block[3]; p < end; p++, b += 4)
> +		* (u32 *) b = (__force u32) __cpu_to_be32(*p);

Here I thought "there has to be a better way" but right now I don't see
one either.

> +	/* Strip trailing whitespace and add newline. */
> +	while (b--, (isspace(*b) || *b == '\0') && b > buf);
> +	strcpy(b + 1, "\n");

	while (condition_with_side_effect)
		;
	back_to_normal;

would be more explicit. If you count an empty loop body as a statement,
then it's even mandated by CodingStyle.
-- 
Stefan Richter
-=====-=-=== --== =-=-=
http://arcgraph.de/sr/



