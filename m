Message-ID: <46544FDF.6070406@s5r6.in-berlin.de>
Date: Wed, 23 May 2007 16:29:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Fwd: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT
	code
References: <200705222152.04471.dan@dennedy.org> <46540983.6020700@joow.be>	
	<46540D62.5000303@s5r6.in-berlin.de> <46542414.3020703@joow.be>	
	<4654281D.5020402@s5r6.in-berlin.de>
	<59ad55d30705230713t638f5019r32519b70aafe9870@mail.gmail.com>
In-Reply-To: <59ad55d30705230713t638f5019r32519b70aafe9870@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: freebob-devel@lists.sf.net, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Pieter Palmers <pieterp@joow.be>

Kristian Høgsberg wrote:
> On 5/23/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> Rather I suggest we aim for
>>   - 32bit userland on 64bit kernel will be supported from Linux 2.6.23
>>     onwards,
...
> For juju all that's needed is to convert fw_cdev_iso_packet to a __u32
> and add accessor macros, I'll try to get a patch out today.

Yes, the new stack is a different matter.  Whatever compat issues Juju
might have should be solved before 2.6.22.  Thanks,
-- 
Stefan Richter
-=====-=-=== -=-= =-===
http://arcgraph.de/sr/



