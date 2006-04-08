Message-ID: <443813C4.9090000@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC: 2.6 patch] the overdue removal of RAW1394_REQ_ISO_{LISTEN,SEND}
References: <20060406224706.GD7118@stusta.de> <44374FC0.3070507@s5r6.in-berlin.de> <200604081218.24544.dan@dennedy.org>
In-Reply-To: <200604081218.24544.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  8 12:51:11 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Adrian Bunk <bunk@stusta.de>, scjody@modernduck.com, linux-kernel@vger.kernel.org

Dan Dennedy wrote:
> Kino still uses the legacy raw1394 iso interface for capture by default; 
> however, it can also still use dv1394. I will accellerate the adoption of the 
> new raw1394 interface since I have already done this for dvgrab 2.0. 
> Cinelerra supports libiec61883 now.
> 
> Unfortunately, gstreamer still uses legacy raw1394 iso interface, but I can 
> nag someone at Fluendo. I think another high profile app that might be 
> affected is GnomeMeeting/Ekiga, but I have not kept close track of it.
> 
> Also, I have not released a version of libraw1394 that contains the 
> deprecation warnings, but I can do so this weekend. And then another release 
> when the removed kernel interfaces are released that removes the functions. 

Then I suggest we adjust the date in 
Documentation/feature-removal-schedule.txt (increment by 1 year?) and 
also list kino and gstreamer as affected application programs there.

It appears from grep'ing through the sources of Ekiga 2.0.1 that it does 
not access (lib)raw1394 by itself.
-- 
Stefan Richter
-=====-=-==- -=-- -=---
http://arcgraph.de/sr/



