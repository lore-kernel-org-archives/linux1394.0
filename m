Date: Sun, 19 Apr 2015 23:55:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: better ways to get strings from descriptor/bus-dependent-info
	leaf in config-rom?
Message-ID: <20150419235557.734ebf9a@kant>
In-Reply-To: <5533380F.8010502@sakamocchi.jp>
References: <5533380F.8010502@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 19 Takashi Sakamoto wrote:
> Recently I'm working for the other ALSA drivers. Then I'd like to get
> strings from below config-rom:
> 
> $ ./jujuutils-0.2/src/crpp < /sys/bus/firewire/devices/fw1/config_rom
>                ROM header and bus information block
> -----------------------------------------------------------------
> 400  040f8ab0  bus_info_length 4, crc_length 15, crc 35504 (should be 22502)
> 404  31333934  bus_name "1394"
> 408  20ff7002  irmc 0, cmc 0, isc 1, bmc 0, cyc_clk_acc 255, max_rec 7 (256)
> 40c  00022eff  company_id 00022e     |
> 410  10067860  device_id ff10067860  | EUI-64 00022eff10067860
> 
>                root directory
> -----------------------------------------------------------------
> 414  0004bccc  directory_length 4, crc 48332
> 418  0300022e  vendor
> 41c  0c0083c0  node capabilities per IEEE 1394
> 420  8d000006  --> eui-64 leaf at 438
> 424  d1000001  --> unit directory at 428
> 
>                unit directory at 428
> -----------------------------------------------------------------
> 428  0003a927  directory_length 3, crc 43303
> 42c  1200022e  specifier id
> 430  13800003  version
> 434  d4000004  --> dependent info directory at 444
> 
>                eui-64 leaf at 438
> -----------------------------------------------------------------
> 438  0002cbb6  leaf_length 2, crc 52150
> 43c  00022eff  company_id 00022e     |
> 440  10067860  device_id ff10067860  | EUI-64 00022eff10067860
> 
>                dependent info directory at 444
> -----------------------------------------------------------------
> 444  0002ae47  directory_length 2, crc 44615
> 448  81000002  --> descriptor leaf at 450
> 44c  82000006  --> bus dependent info leaf at 464
> 
>                descriptor leaf at 450
> -----------------------------------------------------------------
> 450  0004a79e  leaf_length 4, crc 42910
> 454  00000000  textual descriptor
> 458  00000000  minimal ASCII
> 45c  54415343  "TASC"
> 460  414d0000  "AM"
> 
>                bus dependent info leaf at 464
> -----------------------------------------------------------------
> 464  00047b26  leaf_length 4, crc 31526
> 468  00000000
> 46c  00000000
> 470  46572d31
> 474  30383200
> 
> What I want to get is strings from leaf at 450/464, which includes
> vendor/model name. But fw_csr_string() doesn't achieve it, like.
> 
> fw_csr_string(fw_dev->config_rom + 17, CSR_DESCRIPTOR, vendor,
> sizeof(vendor));
> (returns -ENOENT)
> 
> Are there any helper functions or better ways?

Unfortunately the fw_csr_string() is not prepared for this kind of
situation.  The function works for cases like the following one:

               ROM header and bus information block
               -----------------------------------------------------------------
400  04046995  bus_info_length 4, crc_length 4, crc 27029
404  31333934  bus_name "1394"
408  a0649212  irmc 1, cmc 0, isc 1, bmc 0, pmc 0, cyc_clk_acc 100,
               max_rec 9 (1024), max_rom 2, gen 1, spd 2 (S400)
40c  00128700  company_id 001287     | Digital Everywhere Unterhaltungselektronik GmbH
410  36002bd7  device_id 0036002bd7  | EUI-64 0012870036002bd7

               root directory
               -----------------------------------------------------------------
414  00060a52  directory_length 6, crc 2642
418  03001287  vendor: Digital Everywhere Unterhaltungselektronik GmbH
41c  8100000a  --> descriptor leaf at 444
420  17000036  model
424  81000010  --> descriptor leaf at 464
428  0c0083c0  node capabilities per IEEE 1394
42c  d1000001  --> unit directory at 430

               unit directory at 430
               -----------------------------------------------------------------
430  0004cfe9  directory_length 4, crc 53225
434  1200a02d  specifier id: 1394 TA
438  13010001  version: AV/C
43c  17000036  model
440  81000009  --> descriptor leaf at 464

               descriptor leaf at 444
               -----------------------------------------------------------------
444  0007ead7  leaf_length 7, crc 60119
448  00000000  textual descriptor
44c  00000000  minimal ASCII
450  44696769  "Digi"
454  74616c20  "tal "
458  45766572  "Ever"
45c  79776865  "ywhe"
460  72650000  "re"

               descriptor leaf at 464
               -----------------------------------------------------------------
464  0005351c  leaf_length 5, crc 13596
468  00000000  textual descriptor
46c  00000000  minimal ASCII
470  46697265  "Fire"
474  44545620  "DTV "
478  432f4349  "C/CI"

drivers/media/firewire/firedtv-fw.c::node_probe() checks the Model Name
in tis way:
	name_len = fw_csr_string(unit->directory, CSR_MODEL,
				 name, sizeof(name));
	for (i = ARRAY_SIZE(model_names); --i; )
		if (strlen(model_names[i]) <= name_len &&
		    strncmp(name, model_names[i], name_len) == 0)
			break;
	fdtv->type = i;

So, the call to fw_csr_string(dir, key, buf, buf_size) means to
  - look into the ROM directory "dir",
  - search for an immediate entry whose most significant byte
    matches "key",
  - on a match, check whether there is a descriptor entry right after
    that immediate entry,
  - if yes follow the pointer of that descriptor entry,
  - check whether it is a textual descriptor with fixed-width one-byte
    character encoding in minimal ASCII character set and in English
    language,
  - if yes copy the text content to the target buffer.

In other words, this only works with IEEE 1212 defined text leaf
format where the text gives a readable explanation of a preceding
immediate entry.  From IEEE 1212:2001 clause 7.5.4:  "A Descriptor
entry that points to a leaf may appear in any directory.  When it is
present in any directory except a descriptor directory, the object
in the descriptor leaf shall describe the directory entry that
immediately preceded the Descriptor leaf entry.  Except in a
descriptor directory, a Descriptor leaf entry shall not be the first
entry in the directory and shall not immediately follow a Descriptor
directory or leaf entry."  (IEEE 1212:1994 = ISO/IEC 13213:1994 did
not yet contain such a clause.)

Obviously, the dependent info directory of the Config ROM of this
TEAC device does not conform with IEEE 1212:2001 in two aspects:
  - The descriptor entries are not preceded by immediate entries
    which would provide semantic context for the descriptor entries.
  - The second entry of the dependent info directory appears to be a 
    Descriptor entry but carries the key_id of a Bus_Dependent_Info
    entry.

Long story short:  The organization 00022E "TEAC Corp. R& D", who
is the Specifier of your unit directory, invented a non-compliant
format of the dependent info directory, and if you need to access
the data beneath that directory, you need to write an equally
non-compliant interpreter.  I would prefer if the necessary code is
being kept in the TASCAM device driver code (i.e. is not put into
firewire-core).

Actually you only need own code for traversing down to the locations
of the text leaves.  Once you have these locations, you can use
drivers/firewire/core-device.c::textual_leaf_to_string() to perform
the conversion from text leaf to C string.  You can either copy&paste
this code into your driver, or you can turn textual_leaf_to_string()
into an EXPORTed function.  (If you do the latter, rename the function
to begin with the fw_ prefix or fw_csr_ prefix.)

Regarding the code which looks up the locations of the two text
leaves, you can for example look at drivers/firewire/sbp2.c::
sbp2_scan_unit_dir().  The SBP-2 driver generally needs to interpret
several kinds of immediate entries directly in the unit directory,
and sometimes it needs to traverse down into certain subdirectories
(called Logical_Unit_Directory by the SBP-2 standard, but these are
in fact Dependent_Info directories, and the SBP-2 standard defines
what kind of entries can appear in these dependent info directories).
-- 
Stefan Richter
-=====-===== -=-- =--==
http://arcgraph.de/sr/



