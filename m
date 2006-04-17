Message-ID: <44443022.5060903@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Vendor_id and node_bus_match
References: <4413F4E5.2040701@papillon.ru> <4414072C.4000706@s5r6.in-berlin.de> <4415064D.8060402@papillon.ru> <44426D6A.5060700@s5r6.in-berlin.de> <44436E18.4060608@papillon.ru>
In-Reply-To: <44436E18.4060608@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 17 17:19:10 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rumjantsev Egor <rumjantsev@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

Rumjantsev Egor wrote:
> I use gcc 2.96

linux/Documentation/Changes contains a list of compiler versions 
required to build the kernel. Newer versions of Linux 2.6 are not 
supposed to be built with anything older than gcc 3.2.

Moreover, consider what the gcc developers have to say about gcc 2.96. 
http://gcc.gnu.org/gcc-2.96.html

AFAIK gcc 2.95.x was the _last_ version of the gcc 2 series to be 
considered acceptable for kernel compilation before use of gcc 3 bacame 
mandatory.

[your device containd vendor_id...]
>> not within a unit directory, does it?
> 
> Yes, it does :)

If we are speaking about a ROM entry with key 0x3 
(CSR1212_KV_ID_VENDOR), then Linux 2.6 and 2.4 should both find it and 
your driver should match.
-- 
Stefan Richter
-=====-=-==- -=-- =--=-
http://arcgraph.de/sr/



