Subject: Re: Fixed problems running the OHCI 1394 code on Toshiba notebook
From: Ben Collins <ben.collins@ubuntu.com>
In-Reply-To: <46EFED66.8000802@freenet.de>
References: <46EFED66.8000802@freenet.de>
Date: Tue, 18 Sep 2007 11:01:00 -0400
Message-Id: <1190127660.6712.106.camel@cunning>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Frank <fgn123@freenet.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Thanks for the report. CC'ing linux1394-devel to get more comments on
this.

On Tue, 2007-09-18 at 15:23 +0000, Frank wrote:
>   
>  Dear Mr. Collins,
> 
>  I'm running Linux on a Toshiba Satellite 5100-503 notebook with a 
>  Texas Instruments TSB43AB22/A FireWire-Controller.
> 
>  Running the OHCI1394-driver to connect my WD-Harddrive with the code
> built
>  into the kernel didn't work for me though building the 1394-code as a
> module worked
>  perfectly.
> 
>  I found two error messages in my kernel-log:
>  a) PCI: Device 0000:02:07.0 not available because of resource
> collisions
>  b) ohci1394: Failed to enable OHCI hardware.
> 
> ( 0000:02:07.0 is the TI 1394-Controller )
> 
> I figured out that the OHCI-driver's init-function ohci1394_init() in
> ohci1394.c is 
> the problem because the driver is called BEFORE the pci-system has
> allocated the
> IOMEM-resources for the 1394-controller. Changing
> fs_initcall(ohci1394_init)
> to fs_initcall_sync(ohci1394_init) fixed the problem.
> 
> My understanding of the fs_initcall_sync - function is not yet
> complete but I do
> know that the ohci1394_init-function must not be called before the
> 1394-controller
> has been assigned it's resources / the pci-system has been completely
> initialized 
> and it look's like syncing the fs_initcall pretty much does it.
> 
> Your's, Frank.
> 
> Frank Neumann
> fgn123@freenet.de
> 
-- 
Ubuntu   : http://www.ubuntu.com/
Linux1394: http://wiki.linux1394.org/
SwissDisk: http://www.swissdisk.com/




