Date: Thu, 18 Jun 2015 15:09:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [RFC] ohci: ALi M5271 hotfix
Message-ID: <20150618150936.0f8680b0@kant>
In-Reply-To: <20150617072535.GA30533@rhlx01.hs-esslingen.de>
References: <20150617072535.GA30533@rhlx01.hs-esslingen.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Mohr <andi@lisas.de>
Cc: linux1394-devel@lists.sourceforge.net

(adding Cc: linux1394-devel)

On Jun 17 Andreas Mohr wrote:
> Hi,
> 
> initial pre-submission hotfix patch
> 
> (https://bugzilla.redhat.com/show_bug.cgi?id=244576 is related).
> 
> Any useful comments about reasons?
> 
> Thanks.
> 
> 
> --- ohci.c.master	2015-06-17 08:31:07.000000000 +0200
> +++ ohci.c	2015-06-17 09:21:48.000000000 +0200
> @@ -291,11 +291,20 @@
>  #define QUIRK_NO_MSI			0x10
>  #define QUIRK_TI_SLLZ059		0x20
>  #define QUIRK_IR_WAKE			0x40
> +/*
> + * It has been observed
> + * that skipping setting BIBimageValid
> + * makes certain cards (ALi M5271)
> + * work (i.e.: working AT events).
> + */
> +#define QUIRK_ROM_SKIP_BIBIMAGEVALID	0x80
>  
>  /* In case of multiple matches in ohci_quirks[], only the first one is used. */
>  static const struct {
>  	unsigned short vendor, device, revision, flags;
>  } ohci_quirks[] = {
> +	{PCI_VENDOR_ID_AL, PCI_DEVICE_ID_AL_M5271, PCI_ANY_ID,
> +		/* QUIRK_CYCLE_TIMER | ? */ QUIRK_ROM_SKIP_BIBIMAGEVALID},
>  	{PCI_VENDOR_ID_AL, PCI_ANY_ID, PCI_ANY_ID,
>  		QUIRK_CYCLE_TIMER},

The cycle timer quirk is required for
    ALi M5271, listed by lspci as M5253 [10b9:5253]
according to commit 1c1517efe173 "firewire: ohci: enable cycle timer fix
on ALi and NEC controllers" http://git.kernel.org/linus/1c1517efe173 .

>  
> @@ -356,6 +365,7 @@
>  	", disable MSI = "		__stringify(QUIRK_NO_MSI)
>  	", TI SLLZ059 erratum = "	__stringify(QUIRK_TI_SLLZ059)
>  	", IR wake unreliable = "	__stringify(QUIRK_IR_WAKE)
> +	", config ROM skip BIBimageValid = "	__stringify(QUIRK_ROM_SKIP_BIBIMAGEVALID)
>  	")");
>  
>  #define OHCI_PARAM_DEBUG_AT_AR		1
> @@ -2429,9 +2439,14 @@
>  		irqs |= OHCI1394_busReset;
>  	reg_write(ohci, OHCI1394_IntMaskSet, irqs);
>  
> -	reg_write(ohci, OHCI1394_HCControlSet,
> -		  OHCI1394_HCControl_linkEnable |
> +	if (!(ohci->quirks & QUIRK_ROM_SKIP_BIBIMAGEVALID)) {
> +		/* [Specs: BIBimageValid.Set not after linkEnable.Set] */
> +		reg_write(ohci, OHCI1394_HCControlSet,
>  		  OHCI1394_HCControl_BIBimageValid);
> +	}
> +
> +	reg_write(ohci, OHCI1394_HCControlSet,
> +		  OHCI1394_HCControl_linkEnable);

Did you also already try something like

 	reg_write(ohci, OHCI1394_HCControlSet,
-		  OHCI1394_HCControl_linkEnable |
 		  OHCI1394_HCControl_BIBimageValid);
+	flush_writes(ohci);  /* necessary? */
+	reg_write(ohci, OHCI1394_HCControlSet,
+		  OHCI1394_HCControl_linkEnable);

i.e. still set BIBimageValid, but do it separately from linkEnable?

Does your ALi card advertise itself as OHCI 1.0 or OHCI 1.1 compliant?
I need to check my own card.

Notes:
  - OHCI 1.2-draft and 1.1 say "Software may only set [BIBimageValid]
    when HCControl.linkEnable is zero."  OHCI 1.0 does not define
    BIBimageValid, i.e. it is an 1.1 novum.
  - I understand from your bugzilla post that you tried this together with
    SBP-2 I/O.  Targets access an initiator's BIB by quadlet read requests
    according to SBP-2 clause 8.2 and 8.3, thus are not relying on block
    read requests which would be facilitated by OHCI 1.1/1.2-draft 5.5.6.

>  	reg_write(ohci, OHCI1394_LinkControlSet,
>  		  OHCI1394_LinkControl_rcvSelfID |
> 
> 
> 
> Andreas Mohr

-- 
Stefan Richter
-=====-===== -==- =--=-
http://arcgraph.de/sr/



