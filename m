Message-ID: <47D2DBFC.9090505@s5r6.in-berlin.de>
Date: Sat, 08 Mar 2008 19:33:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: use bitwise and to get reg in handle_registers
References: <200803081318.58076.jwilson@redhat.com>
In-Reply-To: <200803081318.58076.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> -	int reg = offset - CSR_REGISTER_BASE;
> +	int reg = offset & ~CSR_REGISTER_BASE;

Isn't the former easier to read?
-- 
Stefan Richter
-=====-==--- --== -=---
http://arcgraph.de/sr/



