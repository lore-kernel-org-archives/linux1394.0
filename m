From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: segmentation faults on bad handles
Message-ID: <20030103183517.A8836@morpheus>
References: <3E1540AE.9070804@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E1540AE.9070804@keyww.com>; from tgriggs@keyww.com on Thu, Jan 02, 2003 at 11:50:06PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  3 15:36:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

> It looks like just about any of the iso functions will segfault if
> you do not have a good handle. Is this good or bad?

Most libraries work that way. Checking the validity of a handle would
involve substantial overhead and would not benefit 99% of
applications. (think of it this way- you wouldn't expect fread() to
work on a null FILE* pointer, right?)

> I have a system which uses 1394 as its primary data aquistion
> source. However, in the event it can't find anything, the system is
> actually still able to be used with secondary data sources. It looks
> like I'll have to maintain a global boolean about whether the
> firewire layer's really all been initialized and wrap a check around
> each call to an libraw api.

This is a common problem and there are many ways to solve
it... e.g. If you are using C++ (or even C with OO conventions), you
could declare a generic "data source" class with virtual member
functions for retrieving data. Then the 1394 interface would be
implemented as a derived class, as would as any other interfaces you
have. Add each active interface to a list, and have your application
call only the interfaces that are on that list. This way you can add
or remove interfaces easily, and inactive ones won't be called.

Regards,
Dan



