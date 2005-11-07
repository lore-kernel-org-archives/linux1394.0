Message-ID: <436FB21F.5000009@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: RFC: remove speed map?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  7 12:02:10 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

does anybody use the SPEED_MAP CSRs in an application or high-level driver?

I wonder if we couldn't remove that feature. See IEEE 1394a-2000 clause 
8.3.2.4.2.

Some time ago I promised to implement support for nodes with link speed 
< phy speed as well as for 1394b nodes with phy speed <> S800. In 
particular, ieee1394 core needs to be able to send async requests at 
other speeds then those obtained from self IDs. At the moment the core 
computes SPEED_MAP from selfIDs, and later on uses speed codes from the 
SPEED_MAP CSRs to prepare packets. I see these alternatives:

A) ieee1394 core continues to use SPEED_MAP. It overwrites the speeds
    computed from selfIDs with the real working speed if necessary. The
    SPEED_MAP will still be there for internal and external users to
    read, but it will not really reflect what 1394-1995 says is to be
    found there.

B) ieee1394 core uses a parallel internal list of working speeds. It
    continues to provide the 1394-1995 SPEED_MAP as is.

C) ieee1394 core uses an internal list of working speeds. The SPEED_MAP
    CSRs are not provided anymore. The new speed list is not accessible
    from outside the core either.

(B) and (C) are fully compliant to 1394a-2000. (A) is a bit questionable 
since 1394-1995 only standardized speed map entries up to S400 and 1394a 
declared the map as obsolete.

I would prefer (C) since it shrinks code size.

Any opinions?

If we get rid of SPEED_MAP, should we announce it as a feature removal 
way ahead of time? I wouldn't think so; 1. Linux nodes never claimed bus 
manager capability yet, therefore it was pure "luck" that it provided a 
SPEED_MAP, 2. 1394a-2000 announced it for us 67 months ago. :-)
-- 
Stefan Richter
-=====-=-=-= =-== --===
http://arcgraph.de/sr/



