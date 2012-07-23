Message-ID: <500DA367.2050303@redhat.com>
Date: Mon, 23 Jul 2012 12:17:59 -0700
From: Andy Grover <agrover@redhat.com>
MIME-Version: 1.0
Subject: finding guids of local fw devices
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: target-devel <target-devel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

Hi Chris,

I'm looking to add sbp support to the target userspace config tools, in
the form of an rtslib .spec file[1].

How does one get a list of the guids for local fw devices that can be
used as targets? I looked under /sys/class/* but didn't see anything.
Should I be looking at /sys/bus/firewire/devices/*/guid? How do I filter
these properly?

Thanks -- Regards -- Andy

[1] examples: https://github.com/agrover/rtslib-fb/tree/master/specs



