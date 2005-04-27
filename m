Message-ID: <4270001F.8020504@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [2.6 patch] drivers/ieee1394/: remove unneeded EXPORT_SYMBOL's
References: <20050417195706.GD3625@stusta.de>	 <20050419191328.GJ1111@conscoop.ottawa.on.ca>	 <1113939827.6277.86.camel@laptopd505.fenrus.org>	 <42657F7C.8060305@s5r6.in-berlin.de>	 <1113981989.6238.30.camel@laptopd505.fenrus.org>	 <426683E9.4080708@s5r6.in-berlin.de> <1114029144.5085.20.camel@kino.dennedy.org>
In-Reply-To: <1114029144.5085.20.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 27 14:13:51 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Dan Dennedy wrote on 2005-04-20:
> There are technical
> merits for removal of the external symbols that I accept. I also accept
> that we have no way of maintaining any sort of stable subsystem for
> external projects we are not aware of or who are not communicating with
> us about their requirements (it goes beyond just a stable interface).
...
> I vote to remove external symbols not used by the Linux1394.org modules
> or the module at http://sourceforge.net/projects/video-2-1394/

Nobody else posted specific requirements so far. So let's clean up the 
API. How about this:
  - Determine a date or event at which unused symbols and functions will
    vanish. ("Unused": Not used by the mainline drivers and video-2-1394
    or any other project of similar scope of which the linux1394
    maintainers are informed soon enough.)
  - Add an according entry to Documentation/feature-removal-schedule.txt.
  - Add warning comments next to obsolete EXPORT_SYMBOLs. Add warning
    printks to obsolete functions? (If there are any.)
Are there proposals for a date? How about end of June?
-- 
Stefan Richter
-=====-=-=-= -=-- ==-==
http://arcgraph.de/sr/



