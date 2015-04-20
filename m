Date: Mon, 20 Apr 2015 15:45:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: better ways to get strings from descriptor/bus-dependent-info
	leaf in config-rom?
Message-ID: <20150420154554.66364e5f@kant>
In-Reply-To: <20150419235557.734ebf9a@kant>
References: <5533380F.8010502@sakamocchi.jp>
	<20150419235557.734ebf9a@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 19 Stefan Richter wrote:
> the call to fw_csr_string(dir, key, buf, buf_size) means to
>   - look into the ROM directory "dir",
>   - search for an immediate entry whose most significant byte
>     matches "key",
>   - on a match, check whether there is a descriptor entry right after
>     that immediate entry,
>   - if yes follow the pointer of that descriptor entry,
>   - check whether it is a textual descriptor with fixed-width one-byte
>     character encoding in minimal ASCII character set and in English
>     language,
>   - if yes copy the text content to the target buffer.
> 
> In other words, this only works with IEEE 1212 defined text leaf
> format where the text gives a readable explanation of a preceding
> immediate entry.

PS,
as background:  The Configuration ROM consists of
  - the bus information block,
  - one or more directories,
  - zero or more leaves.

Bus info block and leaves contain various structured data.
A directory contains an array of entries, with all entries having the
fixed size of 4 bytes.

Each entry in a directory is a key-value pair, with 1 byte key (MSB) and 3
bytes value.  The key is further subdivided into 2 bits type (MSB) and 6
bits key_ID.  The following types exist:
  0 Immediate
  1 CSR offset (points into the address space after ffff'f000'0000)
  2 Leaf (relative pointer into the Config Rom)
  3 Directory (relative pointer into the Config ROM)
So, entries with keys 0x00...0x3f are immediate entries,
entries with keys 0x40...0x7f are CSR offsets,
entries with keys 0x80...0xbf are leaf entries,
and ones with keys 0xc0...0xff are directory entries.

Examples for key_IDs:
  0x01 Descriptor
  0x03 Vendor
  0x12 Specifier_ID
  0x13 Version
  0x14 Dependent_Info
  0x17 Model
Depending on the particular key_ID, the key_ID can be combined with certain
type identifiers.  E.g. Specifier_ID can only occur as an immediate entry
(key 0x12), whereas Dependent_Info can occur as an immediate entry (key
0x14), as a CSR offset (key 0x54), as leaf entry (key 0x94), or as
directory entry (key 0xd4).

Besides certain restrictions on possible combinations of type and key_ID
in keys, there are also restrictions on which entries may or must occur in
which kinds of directories (specified in IEEE 1212, in IEEE 1394, or in
unit architecture specs like SBP-2 or AV/C or vendor definitions).
-- 
Stefan Richter
-=====-===== -=-- =-=--
http://arcgraph.de/sr/



