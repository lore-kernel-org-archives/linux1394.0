From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: TSB43AB22/A Toshiba patch
References: <Pine.LNX.4.61.0502080802200.21283@vista.rtm.home> <d120d50005020806122befb341@mail.gmail.com> <Pine.LNX.4.61.0502082142380.10635@vista.rtm.home>
In-Reply-To: <Pine.LNX.4.61.0502082142380.10635@vista.rtm.home>
MIME-Version: 1.0
Message-Id: <200502081837.14858.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  8 15:38:27 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rob Miller <rob@janerob.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tuesday 08 February 2005 18:22, Rob Miller wrote:
> On Tue, 8 Feb 2005, Dmitry Torokhov wrote:
> 
> > On Tue, 8 Feb 2005 13:13:51 +0100 (WAT), Rob Miller <rob@janerob.com> wrote:
> 
> >> +MODULE_PARM_DESC(toshiba, "Toshiba Legacy-Free BIOS workaround (default=0).");
> 
> > This is probably best done using DMI parser to automatically detect
> > affected boxes and apply the workaround instead of having module
> > parameter.
> 
> Indeed that seems correct, howcome no one mentioned it in the previous 
> thread?  :-)  Seems like this might be a long-ish list of boxes, but 
> searching the web turns up multiple examples of TSB43AB22/A controllers on 
> Toshiba laptops currently working.  I know from the Japanese web page that 
> the Libretto L1 is affected, and I suspect that the 5105-s607 (US version 
> of my UK laptop) is affected, but don't know the DMI data for either of 
> these.
> 
> Be that as it may, here's the current revision of the patch.  Probably the 
> dmi_system_id table should go into ohci1394.h ?
> 

Usually it is bad idea to put variable definitions in .h file, only
declarations. Besides .h files normally define interfaces and who
outside of ohci would care about ochi workarounds?

I think ochi1394.c is the proper place.

-- 
Dmitry



