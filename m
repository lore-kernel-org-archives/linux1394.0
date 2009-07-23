Message-ID: <4A68B626.3060800@s5r6.in-berlin.de>
Date: Thu, 23 Jul 2009 21:12:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] raw1394: Do not leak memory on failed trylock.
References: <200907192140.40026.mb@bu3sch.de>
In-Reply-To: <200907192140.40026.mb@bu3sch.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michael Buesch <mb@bu3sch.de>
Cc: linux1394-devel@lists.sourceforge.net, ben.collins@ubuntu.com

Michael Buesch wrote:
> Do not leak the allocated memory in case the mutex_trylock() failed
> to acquire the lock.

Thanks, committed to linux1394-2.6.git.

This fix is not urgent though, since all raw1394 clients use libraw1394 
and accesses to a libraw1394 handle need to be serialized.  This is 
documented in libraw1394's API reference.
-- 
Stefan Richter
-=====-==--= -=== =-===
http://arcgraph.de/sr/



