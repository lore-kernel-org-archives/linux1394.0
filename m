From: jork-linux1394-devel@os.inf.tu-dresden.de
Subject: Re: OHCI 1394 module usage count
In-Reply-To: <20030910082141.GA26408@localhost>
Message-ID: <Pine.A41.4.56.0309101045400.41614@os.inf.tu-dresden.de>
References: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de>
 <20030910082141.GA26408@localhost>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 01:53:13 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Arne,

> > I am using the ohci 1394 module in Linux 2.4.22 together with an external
> > firewire IDE disk. Upon mounting the device, the usage count of the module
> > is not increased (in contrast to the sbp2 block device module). Is this
> > really the intended behaviour?
>
> The usage count is ok, because it only counts the number of open() calls
> to the driver. As ohci1394 is not controlled by an application, there is
> no open() call to this driver and therefore the reference count is not
> increased.

Well, then there is a problem to the whole usage system: ohci is "used",
when the device is mounted, hence its usage count should (however) be
increased. Currently, I can remove the module while the device is mounted,
with the result one would expect --- crashing the machine sooner or later.

> ( Actually, I think ohci1394 is not even used by sbp2. It only uses the
> ieee1394 module. )

Right. It was just an example.

Jork




