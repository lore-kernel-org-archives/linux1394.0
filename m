Subject: Re: [PATCH 2/11] Convert amdtp driver to compat_ioctl
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050201192801.GP18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca>
	 <20050201192801.GP18202@conscoop.ottawa.on.ca>
Message-Id: <1107313432.8915.2.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 19:10:34 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

FYI, we should plan to drop amdtp and cmp. They are obsolete by
libiec61883. But I committed anyways. Lets drop it once libiec61883 is
launched officially. Regarding that, there are some changes pending due
to the frebob project, which is an important and high profile project in
the LAD group.

On Tue, 2005-02-01 at 14:28 -0500, Jody McIntyre wrote:
> Convert amdtp driver to compat_ioctl
> 
> Signed-off-by: Andi Kleen <ak@muc.de>
> Signed-off-by: Jody McIntyre <scjody@modernduck.com>





