Message-ID: <48FFB462.9030808@s5r6.in-berlin.de>
Date: Thu, 23 Oct 2008 01:16:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libavc1394 possible memory corruption
References: <48FF9C78.40406@joow.be> <tkrat.414c02eb519509ee@s5r6.in-berlin.de>
In-Reply-To: <tkrat.414c02eb519509ee@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> On 22 Oct, Pieter Palmers wrote:
>> The MAX_RESPONSE_SIZE is defined as 512 bytes which is IMHO not 
>> sufficient. I have devices that send more.
[...]          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

> IEEE 1394a-2000 clause 8.3.2.4 specifies the size of the FCP_RESPONSE
> register as 512 bytes.
> 
> The kernel checks this in drivers/ieee1394/csr.c:
> 
> static int write_fcp(struct hpsb_host *host, int nodeid, int dest,
> 		     quadlet_t *data, u64 addr, size_t length, u16 flags)
> {
>         int csraddr = addr - CSR_REGISTER_BASE;
> 
>         if (length > 512)
>                 return RCODE_TYPE_ERROR;

So as you can see, there will never ever get more than 512 bytes through 
to the application client.  If the application believes that it got 
more, does it perhaps mistake two subsequently received frames as one?
-- 
Stefan Richter
-=====-==--- =-=- =-===
http://arcgraph.de/sr/



