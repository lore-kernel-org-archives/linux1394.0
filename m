From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH 2/11] Convert amdtp driver to compat_ioctl
Message-ID: <20050202041024.GD18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca> <20050201192801.GP18202@conscoop.ottawa.on.ca> <1107313432.8915.2.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1107313432.8915.2.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 20:15:57 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, Feb 01, 2005 at 10:03:52PM -0500, Dan Dennedy wrote:
> FYI, we should plan to drop amdtp and cmp. They are obsolete by
> libiec61883. But I committed anyways. Lets drop it once libiec61883 is
> launched officially. Regarding that, there are some changes pending due
> to the frebob project, which is an important and high profile project in
> the LAD group.

That makes sense.  I wasn't sure how far along replacement efforts are.
What users, if any, are there for this code?  If there may be more than
a few, we should keep it around for a while (6 months - 1 year) and
put a notice in Documentation/feature-removal-schedule.txt or similar.

Jody



