From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: OHCI 1394 module usage count
Message-ID: <20030910082141.GA26408@localhost>
References: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de>
Mime-Version: 1.0
In-Reply-To: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 01:22:33 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reply to the mail from jork-linux1394-devel@os.inf.tu-dresden.de (jork-linux1394-devel@os.inf.tu-dresden.de):

> Hi,
> 
> I am using the ohci 1394 module in Linux 2.4.22 together with an external
> firewire IDE disk. Upon mounting the device, the usage count of the module
> is not increased (in contrast to the sbp2 block device module). Is this
> really the intended behaviour?

The usage count is ok, because it only counts the number of open() calls to the 
driver. As ohci1394 is not controlled by an application, there is no open() call 
to this driver and therefore the reference count is not increased. 

The sbp2 module is opened with an open() call and therefore the reference count 
increases. 

( Actually, I think ohci1394 is not even used by sbp2. It only uses the ieee1394 
  module. )

 -Arne



> 



