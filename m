From: jork-linux1394-devel@os.inf.tu-dresden.de
Subject: OHCI 1394 module usage count
Message-ID: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 00:53:06 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I am using the ohci 1394 module in Linux 2.4.22 together with an external
firewire IDE disk. Upon mounting the device, the usage count of the module
is not increased (in contrast to the sbp2 block device module). Is this
really the intended behaviour?

Best regards,
Jork

-- 
Dipl.-Inf. Jork Loeser               Dresden University of Technology
Department of Computer Science       Operating Systems Research Group
Phone: +49 (351) 4633-8056           Fax: +49 (351) 4633-8284



