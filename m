Message-ID: <45450CA1.3000008@s5r6.in-berlin.de>
Date: Sun, 29 Oct 2006 21:18:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [rfc patch] ieee1394: nodemgr: revise semaphore protection of
	driver core data
References: <tkrat.2407a13c0fa37837@s5r6.in-berlin.de>
	<tkrat.dc92ad51062d41bb@s5r6.in-berlin.de>
In-Reply-To: <tkrat.dc92ad51062d41bb@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dave Jones <davej@redhat.com>, Ben Collins <bcollins@ubuntu.com>, Greg KH <gregkh@suse.de>, linux-kernel@vger.kernel.org

I wrote on 2006-10-22:
[I wrote on 2006-10-22:
|| This may or may not be related to
|| https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=188140
|| (System freezes while hald is accessing FireWire sysfs data.)
]
No, it's certainly unrelated. In the meantime the problem was also
encountered if the same device was connected via USB.

> # modprobe -r ohci1394
> Segmentation fault
...
> Oct 22 17:24:08 shuttle kernel: BUG: unable to handle kernel NULL pointer dereference at virtual address 0000002c
...
> Oct 22 17:24:08 shuttle kernel: EIP is at klist_del+0x14/0x50
...

Since then the oops did never happen under 2.6.18.1 plus this patch and
other ieee1394 updates. I.e. that one was certainly a problem in
2.6.19-rc2. I will continue testing on 2.6.19-rcX.
-- 
Stefan Richter
-=====-=-==- =-=- ===-=
http://arcgraph.de/sr/



