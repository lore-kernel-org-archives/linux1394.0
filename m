Message-ID: <42F31C5C.30805@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: _Not_ getting rid of raw1394_update_config_rom?
References: <20050804202039.GP31896@conscoop.ottawa.on.ca> <1123206175.2955.35.camel@mightymouse>
In-Reply-To: <1123206175.2955.35.camel@mightymouse>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 01:01:13 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Steve Kinneberg wrote:
> On Thu, 2005-08-04 at 16:20 -0400, Jody McIntyre wrote:
...
>>My reason is that there are things that can not be done by
>>raw1394_modify_config_rom, specifically changing non-user entries.  For
>>example, with the old API, I can change my Vendor ID and descriptor to
>>match an mLAN device in order to pretend to be that device.  This is not
>>possible using the new API as far as I can tell.
...
> The old API had serious race conditions if multiple userspace programs
> were to use it at the same time.  The method of updating the ConfigROM
> from userspace was not atomic.  With the inclusion of dynamic ConfigROM
> support (starting in 2.6.4), new problems with the old API were created.
...
> Besides, why would you want to spoof the Vendor ID and descriptor to
> match some mLAN device?  The Vendor ID should _NEVER_ be used to
> indicate the capability of a device.
...

I understood Jody referred to an implementation of an impostor of
another device, which is obviously a quite special application.

I see this alternative: Keep both APIs (ugly and dangerous), or dump
the old API and extend the new API for modification of non-user entries
(may be difficult or even impossible to do this cleanly either).
-- 
Stefan Richter
-=====-=-=-= =--- --=-=
http://arcgraph.de/sr/



