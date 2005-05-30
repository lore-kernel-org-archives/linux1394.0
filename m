Message-ID: <429B4BAE.7020505@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PL3507 and testing Al Viro's patch
References: <46a038f9050528042830d7d535@mail.gmail.com>	 <46a038f90505290629249a53d2@mail.gmail.com>	 <4299E931.8030406@s5r6.in-berlin.de> <46a038f9050530005472a0f452@mail.gmail.com>
In-Reply-To: <46a038f9050530005472a0f452@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 30 10:23:54 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Martin Langhoff <martin.langhoff@gmail.com>

Martin Langhoff wrote:
>> sbp2's sbp2_parse_unit_directory() parses the config ROM and prints
>> a firmware revision value if debug logging is enabled or
>> force_inquiry_hack=1 was given. [...] BTW, there is also a ROM field
>> that should identify the command set that is implemented by a unit.

> Haven't spotted either in the logs

I forgot: sbp2.c has its own debug macros. They can be enabled by 
un-commenting respective definitions at the top of sbp2.c. The general 
verbose logging option for the 1394 drivers does not affect sbp2.

>> I am running kernel.org's Linux 2.6.11.5 with 1394 drivers at revision
>> 1284. [...]
> 
> Cool. I'm shooting for 2.6.11.9, but may downgrade to match your revision. 

The 2.6.11.x kernels are virtually identical. (Only fixes of certain 
importance go into this kernel line, and only if it is obvious that they 
cannot break anything.)
-- 
Stefan Richter
-=====-=-=-= -=-= ====-
http://arcgraph.de/sr/



