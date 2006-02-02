Message-ID: <43E2557E.7020005@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: mem1394 working
References: <1138893534.5063.1.camel@localhost>
In-Reply-To: <1138893534.5063.1.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  2 10:50:07 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> I collected everything on
> http://johannes.sipsolutions.net/Projects/mem1394

A quick remark about your new add-mem1394-to-build.patch: I assume you 
would like to get this driver into the "official" kernel. Therefore you 
  should not make it dependent on CONFIG_IEEE1394_EXPORT_FULL_API. 
Instead, export all 1394 core symbols which mem1394 needs. 
CONFIG_IEEE1394_EXPORT_FULL_API is only meant to provide a certain level 
of compatibility to out-of-tree projects.

mem1394.c and mem1394.h should be provided in Linux' canonical patch 
format too. (Could both be put into add-mem1394-to-build.patch.)

I will hopefully have some time at the weekend for a test and a few more 
comments. In general, I think mem1394 is a nice feature addition. Sure, 
  it has a limited user base and some of its functionality could be 
implemented in userspace. OTOH there is no overwhelming amount of new 
kernel code required, and a userspace application could obviously not 
present an interface which comes as close to /dev/mem as mem1394's 
character devices. Mem1394 might also draw attention of more kernel 
hackers to the 1394 subsystem.

The dynamic-ieee1394-chardev.patch --- i.e. half of the 1394 core 
changes to accomodate mem1394 --- might get additional use later if more 
secure raw1394 interfaces to userspace will be created. (Except if fully 
dynamic majors + minors will be preferred by then.)

> If you want, I'll post the patches for a wider audience to lkml.

It's up to you. I recommend you do so, either now or after you got more 
comments from the linux1394 fellows. Please Cc linux1394-devel if you 
post mem1394 at LKML.
-- 
Stefan Richter
-=====-=-==- --=- ---=-
http://arcgraph.de/sr/




