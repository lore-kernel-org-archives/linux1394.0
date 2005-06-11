Message-ID: <42AA91F8.8090902@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: config ROM access by libraw1394 (was Re: SBP-2 target implementation)
References: <5b45756a0506091219539cb86b@mail.gmail.com>	 <1118369002.11650.5.camel@localhost.localdomain>	 <42A93C15.8040804@s5r6.in-berlin.de> <1118449542.11646.16.camel@localhost.localdomain>
In-Reply-To: <1118449542.11646.16.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 11 00:27:25 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Steve Kinneberg wrote:
> On Fri, 2005-06-10 at 09:07 +0200, Stefan Richter wrote:
>> The current libraw1394 can get the ROM image and exchange it by a
>> new image.
> 
> That's the old API.  I created a new one to work with the new dynamic
> ConfigROM capability that was added to the 2.6 kernels.
...
>  I didn't push it very hard back then because someone was concerned
> about it's  incompatibility with the old API.
...

 From today's point of view, what are the chances that someone runs two 
or more userspace programs which change the configuration ROM, using the 
old and new API concurrently? Those who do may have means to get the old 
program updated.

Why not
1. add the new API,
2. keep 50% of the old API in the long run (raw1394_get_config_rom),
3. immediately deprecate the other 50% (raw1394_update_config_rom),
    add warnings at compile time and run time of programs and of the
    driver (cpp directives in libraw1394/raw1394.h, output to stderr,
    output to syslog),
4. remove raw1394_update_config_rom in a few years?

The 3rd step could even be done before the 1st step. :-)
-- 
Stefan Richter
-=====-=-=-= -==- -=-==
http://arcgraph.de/sr/



