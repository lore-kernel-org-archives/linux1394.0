Message-ID: <5535013F.1030407@sakamocchi.jp>
Date: Mon, 20 Apr 2015 22:38:07 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: better ways to get strings from descriptor/bus-dependent-info
	leaf in config-rom?
References: <5533380F.8010502@sakamocchi.jp> <20150419235557.734ebf9a@kant>
In-Reply-To: <20150419235557.734ebf9a@kant>
Content-Type: text/plain; charset="windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

On Apr 20 2015 06:55, Stefan Richter wrote:
> Obviously, the dependent info directory of the Config ROM of this
> TEAC device does not conform with IEEE 1212:2001 in two aspects:
>   - The descriptor entries are not preceded by immediate entries
>     which would provide semantic context for the descriptor entries.
>   - The second entry of the dependent info directory appears to be a=20
>     Descriptor entry but carries the key_id of a Bus_Dependent_Info
>     entry.
>=20
> Long story short:  The organization 00022E "TEAC Corp. R& D", who
> is the Specifier of your unit directory, invented a non-compliant
> format of the dependent info directory, and if you need to access
> the data beneath that directory, you need to write an equally
> non-compliant interpreter.  I would prefer if the necessary code is
> being kept in the TASCAM device driver code (i.e. is not put into
> firewire-core).

I"m OK to include these codes into the driver. I wonder why this vendor
didn't follow these specifications...

> Actually you only need own code for traversing down to the locations
> of the text leaves.  Once you have these locations, you can use
> drivers/firewire/core-device.c::textual_leaf_to_string() to perform
> the conversion from text leaf to C string.  You can either copy&paste
> this code into your driver, or you can turn textual_leaf_to_string()
> into an EXPORTed function.  (If you do the latter, rename the function
> to begin with the fw_ prefix or fw_csr_ prefix.)
>=20
> Regarding the code which looks up the locations of the two text
> leaves, you can for example look at drivers/firewire/sbp2.c::
> sbp2_scan_unit_dir().  The SBP-2 driver generally needs to interpret
> several kinds of immediate entries directly in the unit directory,
> and sometimes it needs to traverse down into certain subdirectories
> (called Logical_Unit_Directory by the SBP-2 standard, but these are
> in fact Dependent_Info directories, and the SBP-2 standard defines
> what kind of entries can appear in these dependent info directories).

Thanks for indicating the sample. I try to write codes to traverse the
leaves.


Regards

Takashi Sakamoto



