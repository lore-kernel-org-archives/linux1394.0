From: Ben Collins <bcollins@debian.org>
Subject: Re: csr1212 status
Message-ID: <20030619025352.GZ542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org> <1055961041.6044.7069.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1055961041.6044.7069.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 21:03:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

> Regarding the bit endianess of some of the data structures, they are put
> there for the generation and parsing of config rom images.  My plan is
> that the bus code (ieee1394.o in this case) would actually handle the

Well, seems I was wrong about you being right about how to handle the
endianess :)

Take the csr1212_keyval_img as an example. The prior setup was wrong in
that you were doing bitswapping, and it only needs byteswapping, which
would make it look like:

#if defined(__BIG_ENDIAN)
struct csr1212_keyval_img {
        struct {
                u8 type         :2;
                u8 id           :6;
        } __attribute__((packed)) key;
        u32 value               :24;
} __attribute__((packed));
#elif defined(__LITTLE_ENDIAN)
struct csr1212_keyval_img {
        struct {
                u8 type         :2;
                u8 id           :6;
        } __attribute__((packed)) key;
        u32 value               :24;
} __attribute__((packed));
#else
#error Unknown bit field type
#endif

Well, the "key" would always be correct, but even with this the "value"
will still be bigendian. Thing of it this way with this struct:

BE: 	0x01000001	(key 0x01, value 0x000001)

LE:	0x01000001	(value 0x010000, key 0x01)

Doesn't exactly equate. So, you will have to byteswap first, and then
put it into a single native struct (the top one). Either that or make
some macros that do the byteswapping, like:

#define CSR1212_KV_KEY(quad)	(be32_to_cpu(quad) >> 24)
#define CSR1212_KV_VAL(quad)	(be32_to_cpu(quad) & 0xffffff)

I prefer the macros.

The rest of what you are saying I agree with though. Probably wont be
able to do csr1212 without it handling the byteswapping aswell.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



