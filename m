Subject: Re: [PATCH] pcilynx: add_card: reduce stack usage
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050202182910.GB21958@conscoop.ottawa.on.ca>
References: <41FDAF7A.2050901@osdl.org>
	 <20050202182910.GB21958@conscoop.ottawa.on.ca>
Message-Id: <1107456293.2759.23.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  3 10:52:42 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: "Randy.Dunlap" <rddunlap@osdl.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Ben Collins <bcollins@debian.org>

On Wed, 2005-02-02 at 13:29 -0500, Jody McIntyre wrote:
> On Sun, Jan 30, 2005 at 08:09:30PM -0800, Randy.Dunlap wrote:
> > 
> > pcilynx: reduce stack usage in add_card(),
> > from 800 to 308 bytes (on i386), by dynamically allocating
> > 	struct i2c_adapter i2c_adapter;  /* 492 bytes */
> 
> Looks good, works fine with my pcilynx.  I've applied this to my tree
> and will send it upstream early next week.  Can someone put it in SVN?

checked in to svn now.
I have received a pcilynx PCI card now - it was only $80 from
fwdepot.com.





