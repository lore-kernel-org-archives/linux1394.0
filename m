Subject: Re: config rom management
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Pine.LNX.4.44.0211071625380.1470-100000@jeckle.adv>
References: <Pine.LNX.4.44.0211071625380.1470-100000@jeckle.adv>
Message-Id: <1036719809.6529.8.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov  7 17:52:01 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2002-11-07 at 11:31, Matthew Spencer wrote:
> 
> Hi All,
> 
> Is there currently a way of a driver (ie eth1394) adding its capabilities 
> to the config rom of the device?
> I suppose the question I'm really asking is do we currently have a way of 
> managing (ie adding, removing, amending) entries to our hosts config rom 
> structure.
> 
No, however, there are functions available to get the current ROM image
and replace it with a new one. This is exposed out to userspace in
libraw1394, and I have started some functions to make it easy to
manipulate the root directory and add unit directories. These functions
are in librom1394, which is a part of libavc1394. They are currently
only in cvs as it requires the subversion version of libraw1394. You can
make a little user space utility that runs on system init, or you can
copy the code and modify as needed for your particular needs within your
kernel driver.





