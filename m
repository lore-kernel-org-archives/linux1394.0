Message-ID: <41ED943F.2050709@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
MIME-Version: 1.0
Subject: Re: [UPDATE PATCH] ieee1394/sbp2: use ssleep() instead of schedule_timeout()
References: <20050107213400.GD2924@us.ibm.com>	 <17a9eec54394ded0a28295a6548a5c65@localhost>	 <20050110173945.GB3099@us.ibm.com>	 <1105678375.7830.81.camel@kino.dennedy.org>	 <41E7AA0E.4030103@s5r6.in-berlin.de> <857f673d05011801074cf9449d@mail.gmail.com>
In-Reply-To: <857f673d05011801074cf9449d@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 18 14:59:42 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dasha Hu wrote:
> I am working on sbp2/ieee1394 now.
> 
> I can't understand your discussion because I can't understand the
> things such as "set_current_state", "schedule_timeout" and "ssleep". I
> can't find anything about them except for source code.
> 
> Do you read the kernel source code directly? Or could you help me?

I for one used to look such things up in the source so far, e.g. through
http://lxr.linpro.no/source/ . I did not come across good secondary
documentation so far. (Maybe it's because I did not took the time yet to
really search for good documentation.)
-- 
Stefan Richter
-=====-=-=-= ---= =--=-
http://arcgraph.de/sr/



