Message-ID: <42F3E05F.6010700@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: _Not_ getting rid of raw1394_update_config_rom?
References: <20050804202039.GP31896@conscoop.ottawa.on.ca> <1123206175.2955.35.camel@mightymouse> <42F31C5C.30805@s5r6.in-berlin.de> <20050805204842.GY31896@conscoop.ottawa.on.ca>
In-Reply-To: <20050805204842.GY31896@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 14:57:19 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> Why is it dangerous?  Do you think people will actually use it for
> production-class code given the new API?  I am also adding the following
> comment to raw1394.h:
[...]

You are right. People who need to modify the ROM _can_ be made aware
of that there are in fact two different access methods and which risks
lie in the older one.
-- 
Stefan Richter
-=====-=-=-= =--- --=-=
http://arcgraph.de/sr/



