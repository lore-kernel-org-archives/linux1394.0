Message-ID: <48D7F5BA.301@s5r6.in-berlin.de>
Date: Mon, 22 Sep 2008 21:44:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] v3: add support for ISO resource management
References: <20080909205955.GB3954@redhat.com>
In-Reply-To: <20080909205955.GB3954@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> +int
> +fw_allocate_resource(struct fw_iso_resource *r,
> +		     void (*callback)(struct fw_iso_resource *, int))

fw_iso_allocate_resource() or something like that would be a more 
consistent name for a function in fw-iso.c.

> +EXPORT_SYMBOL(fw_allocate_resource);

Unused symbol.  Remove this export.

> +int
> +fw_free_resource(struct fw_iso_resource *r,
> +		 void (*callback)(struct fw_iso_resource *, int))

fw_iso_free_resource() perhaps.

> +EXPORT_SYMBOL(fw_free_resource);

Unused symbol.
-- 
Stefan Richter
-=====-==--- =--= =-==-
http://arcgraph.de/sr/



