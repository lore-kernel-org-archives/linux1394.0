Subject: Re: csr1212 status
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030619025352.GZ542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org>
	 <1055961041.6044.7069.camel@stevek>
	 <20030619025352.GZ542@hopper.phunnypharm.org>
Content-Type: multipart/mixed; boundary="=-WoWmVMgZdGsR4KSoXdzp"
Message-Id: <1055997099.1363.110.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 21:43:12 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

--=-WoWmVMgZdGsR4KSoXdzp
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Try the attached test program on a little endian machine.  I do believe
that the bitswapping in the bit fields is necessary.  The last line
printed out in the test program is the correct value as for placement in
the config rom.  The top 2 lines should be correct when run on a big
endian machine.


On Wed, 2003-06-18 at 19:53, Ben Collins wrote:
> > Regarding the bit endianess of some of the data structures, they are put
> > there for the generation and parsing of config rom images.  My plan is
> > that the bus code (ieee1394.o in this case) would actually handle the
> 
> Well, seems I was wrong about you being right about how to handle the
> endianess :)
> 
> Take the csr1212_keyval_img as an example. The prior setup was wrong in
> that you were doing bitswapping, and it only needs byteswapping, which
> would make it look like:
> 
> #if defined(__BIG_ENDIAN)
> struct csr1212_keyval_img {
>         struct {
>                 u8 type         :2;
>                 u8 id           :6;
>         } __attribute__((packed)) key;
>         u32 value               :24;
> } __attribute__((packed));
> #elif defined(__LITTLE_ENDIAN)
> struct csr1212_keyval_img {
>         struct {
>                 u8 type         :2;
>                 u8 id           :6;
>         } __attribute__((packed)) key;
>         u32 value               :24;
> } __attribute__((packed));
> #else
> #error Unknown bit field type
> #endif
> 
> Well, the "key" would always be correct, but even with this the "value"
> will still be bigendian. Thing of it this way with this struct:
> 
> BE: 	0x01000001	(key 0x01, value 0x000001)
> 
> LE:	0x01000001	(value 0x010000, key 0x01)
> 
> Doesn't exactly equate. So, you will have to byteswap first, and then
> put it into a single native struct (the top one). Either that or make
> some macros that do the byteswapping, like:
> 
> #define CSR1212_KV_KEY(quad)	(be32_to_cpu(quad) >> 24)
> #define CSR1212_KV_VAL(quad)	(be32_to_cpu(quad) & 0xffffff)
> 
> I prefer the macros.
> 
> The rest of what you are saying I agree with though. Probably wont be
> able to do csr1212 without it handling the byteswapping aswell.

--=-WoWmVMgZdGsR4KSoXdzp
Content-Disposition: attachment; filename=test.c
Content-Type: text/x-c; name=test.c; charset=
Content-Transfer-Encoding: 7bit

#include <stdio.h>
#include <netinet/in.h>

typedef unsigned char u8;
typedef unsigned int u32;

union foo_be {
	struct {
		struct {
			u8 type         :2;
			u8 id           :6;
		} __attribute__((packed)) key;
		u32 value               :24;
	} __attribute__((packed)) kvi;
	u32 raw;
	char ba[4];
};

union foo_le {
	struct {
		u32 value               :24;
		struct {
			u8 id           :6;
			u8 type         :2;
		} __attribute__((packed)) key;
	} __attribute__((packed)) kvi;
	u32 raw;
	char ba[4];
};

int main(int argc, char **argv)
{
	union foo_be fbe;
	union foo_le fle;

	fbe.kvi.key.type = 0x01;
	fbe.kvi.key.id = 0x02;
	fbe.kvi.value = 0x03;

	fle.kvi.key.type = 0x01;
	fle.kvi.key.id = 0x02;
	fle.kvi.value = 0x03;

	printf("BE struct: %08x => %02x %02x %02x %02x\n",
	       fbe.raw, fbe.ba[0], fbe.ba[1], fbe.ba[2], fbe.ba[3]);

	fbe.raw = htonl(fbe.raw);

	printf("byteswapped BE struct: %08x => %02x %02x %02x %02x\n",
	       fbe.raw, fbe.ba[0], fbe.ba[1], fbe.ba[2], fbe.ba[3]);

	printf("LE struct: %08x => %02x %02x %02x %02x\n",
	       fle.raw, fle.ba[0], fle.ba[1], fle.ba[2], fle.ba[3]);

	fle.raw = htonl(fle.raw);

	printf("byteswapped LE struct: %08x => %02x %02x %02x %02x\n",
	       fle.raw, fle.ba[0], fle.ba[1], fle.ba[2], fle.ba[3]);

	return 0;
}

--=-WoWmVMgZdGsR4KSoXdzp--




