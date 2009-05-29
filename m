MIME-Version: 1.0
In-Reply-To: <f5ed160d0905291533l276d1368h896aca8554da8876@mail.gmail.com>
References: <f5ed160d0905291533l276d1368h896aca8554da8876@mail.gmail.com>
Date: Fri, 29 May 2009 22:47:49 +0000
Message-ID: <f5ed160d0905291547n2c249da2x87c806318d18ff7b@mail.gmail.com>
Subject: question
From: Michael Williamson <michael.h.williamson@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, I have a question.

I am trying to use the libdc1394 with an industrial Firewire camera
on kernel 2.6.27.24-170.2.68.fc10.i686 with the modules

  firewire_ohci          22532  0
  firewire_core          35616  1 firewire_ohci

and the "/dev/fw*" device files. It gets into a state where it hangs
trying to dequeue a image, using my own program or the dc1394 example
program "grab_gray_image.c", and generates a syslog message:

 kernel: firewire_ohci: context_stop: still active (0x40000451)

How do I clear this condition?

lspci shows:

 00:0b.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6306 Fire II
IEEE 1394   OHCI Link Layer Controller (rev 46)

The versions are "libdc1394.so.22.1.0" and "/usr/lib/libraw1394.so.11.0.1"

Thanks,
-Mike



