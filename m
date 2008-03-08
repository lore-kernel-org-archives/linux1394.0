Message-ID: <47D3077E.80202@redhat.com>
Date: Sat, 08 Mar 2008 16:39:10 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: use bitwise and to get reg in handle_registers
References: <200803081318.58076.jwilson@redhat.com>
	<47D2DBFC.9090505@s5r6.in-berlin.de>
	<tkrat.7f2c5a7b72305c40@s5r6.in-berlin.de>
In-Reply-To: <tkrat.7f2c5a7b72305c40@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I wrote:
>> Jarod Wilson wrote:
>>> -	int reg = offset - CSR_REGISTER_BASE;
>>> +	int reg = offset & ~CSR_REGISTER_BASE;
>> Isn't the former easier to read?
> 
> Well, it generates a slightly smaller fw-transaction.o file for 32bit
> CPUs (32 bytes smaller on i686, firewire-core.ko stays the same though).
> 
> I think I'll take the patch if nobody protests. :-)

Yeah, subtraction is perhaps a bit easier to read, but the more 
efficient code is exactly what I was going for there. :)

-- 
Jarod Wilson
jwilson@redhat.com




