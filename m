From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: CSR1212 Image generation
References: <200306301023.58702.fgretief@sun.ac.za> <200307031050.45572.fgretief@sun.ac.za> <1057282959.26642.8254.camel@stevek>
In-Reply-To: <1057282959.26642.8254.camel@stevek>
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_61SC/vUfYwJDyiD"
Message-Id: <200307071021.14323.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  7 01:22:10 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kinnebergsteve@acmsystems.com
Cc: linux1394-devel@lists.sourceforge.net

--Boundary-00=_61SC/vUfYwJDyiD
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello Steve, 

On Friday 04 July 2003 03:42, Steve Kinneberg wrote:
> On Thu, 2003-07-03 at 01:50, Francois Retief wrote:
> > On Tuesday 01 July 2003 19:14, Steve Kinneberg wrote:
> > > On Mon, 2003-06-30 at 10:49, Steve Kinneberg wrote:
> > > > Francois,
> > > > I'm in the process of redoing the generate and parse routines to deal
> > > > with the Extended ROM functionality.  Something that I hadn't thought
> > > > of until last week is that there may need to be multiple Extended
> > > > ROMs.  An
> > >
> > > I've committed my changes.
> > >
> > > The generated image is in the linked list of struct
> > > csr1212_csr_rom_cache's.
> >
> > Thanks.  I will test it this week end.
>
> Great!  Be sure to grab SVN version 989 (or later) as I've just
> committed a bunch of fixes to the new image generation code.  There may
> also be some small interface changes as well.
>
> Thanks.

I grabbed SVN 990 from the website and tested the ROM generation stuff.  I 
have to report that the algorithm has a major flaw.  The current algorithm 
assume that offset values for leafs and directories can be negative.   IEEE 
1212 uses only 24-bit unsigned values.  

I used my previous work and modified the algorithm to fix the problem. During 
the flat-list layout, a keyval is now first removed from the layout list 
before it is inserted at the tail.    As a result, one cannot construct the 
flat list _and_ assign keyval offsets in the same loop.  I had to split the 
layout generation and offset assignment into different loops.   

I also added code to optimize the extended key entries.  I tested the code for 
different kinds of tree layouts.  Especially trees with multiple pointers to 
the same keyval was tested (the cause of the negative offsets previously).

Next I have to test the parser code.  Attached to the email is the files I 
have changed.   There is still some more tests I want to do, so expect an 
update later this week (if I can get the time ;-)

Cheers 
  Francois Retief

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University

--Boundary-00=_61SC/vUfYwJDyiD
Content-Type: text/x-csrc;
  charset="utf-8";
  name="csr1212.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="csr1212.c"

/*
 * csr1212.c -- IEEE 1212 Control and Status Register support for Linux
 * 
 * Copyright (C) 2003 Francois Retief <fgretief@sun.ac.za>
 *                    Steve Kinneberg <kinnebergsteve@acmsystems.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software Foundation,
 * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */


/* TODO List:
 * - Verify interface consistency: i.e., public functions that take a size
 *   parameter expect size to be in bytes.
 * - Convenience functions for reading a block of data from a given offset.
 */

#ifndef __KERNEL__
#include <string.h>
#endif

#include "csr1212.h"


/* Permitted key type for each key id */
#define __I (1 << CSR1212_KV_TYPE_IMMEDIATE)
#define __C (1 << CSR1212_KV_TYPE_CSR_OFFSET)
#define __D (1 << CSR1212_KV_TYPE_DIRECTORY)
#define __L (1 << CSR1212_KV_TYPE_LEAF)
static const u_int8_t csr1212_key_id_type_map[0x30] = {
	0,			/* Reserved */
	__D | __L,		/* Descriptor */
	__I | __D | __L,	/* Bus_Dependent_Info */
	__I | __D | __L,	/* Vendor */
	__I,			/* Hardware_Version */
	0, 0,			/* Reserved */
	__D | __L,		/* Module */
	0, 0, 0, 0,		/* Reserved */
	__I,			/* Node_Capabilities */
	__L,			/* EUI_64 */
	0, 0, 0,		/* Reserved */
	__D,			/* Unit */
	__I,			/* Specifier_ID */
	__I,			/* Version */
	__I | __C | __D | __L,	/* Dependent_Info */
	__L,			/* Unit_Location */
	0,			/* Reserved */
	__I,			/* Model */
	__D,			/* Instance */
	__L,			/* Keyword */
	__D,			/* Feature */
	__L,			/* Extended_ROM */
	__I,			/* Extended_Key_Specifier_ID */
	__I,			/* Extended_Key */
	__I | __C | __D | __L,	/* Extended_Data */
	__L,			/* Modifiable_Descriptor */
	__I,			/* Directory_ID */
	__I,			/* Revision */
};
#undef __I
#undef __C
#undef __D
#undef __L


static inline void free_keyval(struct csr1212_keyval *kv);

#define quads_to_bytes(_q) ((_q) * sizeof(u_int32_t))
#define bytes_to_quads(_b) (((_b) + sizeof(u_int32_t) - 1) / sizeof(u_int32_t))
#define csr1212_crc16_be(_b, _l) CSR1212_CPU_TO_BE32(csr1212_crc16((_b), (_l)))

u_int16_t csr1212_crc16(const u_int32_t *buffer, size_t length)
{
	int shift;
	u_int32_t data;
	u_int16_t sum, crc = 0;

	for (; length; length--) {
		data = CSR1212_BE32_TO_CPU(*buffer);
		buffer++;
		for (shift = 28; shift >= 0; shift -= 4 ) {
			sum = ((crc >> 12) ^ (data >> shift)) & 0xf;
			crc = (crc << 4) ^ (sum << 12) ^ (sum << 5) ^ (sum);
		}
		crc &= 0xffff;
	}

	return crc;
}

static inline struct csr1212_dentry *csr1212_find_keyval(struct csr1212_keyval *dir,
							 struct csr1212_keyval *kv)
{
	struct csr1212_dentry *pos;

	for (pos = dir->value.directory.dentries_head;
	     pos != NULL; pos = pos->next) {
		if (pos->kv == kv)
			return pos;
	}
	return NULL;
}


static inline struct csr1212_keyval *csr1212_find_keyval_offset(struct csr1212_keyval *kv_list,
								u_int32_t offset)
{
	struct csr1212_keyval *kv;

	for (kv = kv_list; kv != NULL; kv = kv->next) {
		if (kv->offset == offset)
			return kv;
	}
	return NULL;
}


/* Creation Routines */
struct csr1212_csr *csr1212_create_csr(struct csr1212_bus_ops *ops,
				       size_t bus_info_size, void *private)
{
	struct csr1212_csr *csr;

	csr = CSR1212_MALLOC(sizeof(*csr) + bus_info_size);
	if (!csr)
		return NULL;

	csr->cache_head = 
		csr1212_rom_cache_malloc(CSR1212_CONFIG_ROM_SPACE_OFFSET,
					 CSR1212_CONFIG_ROM_SPACE_SIZE);
	if (!csr->cache_head) {
		CSR1212_FREE(csr);
		return NULL;
	}

        /* The keyval key id is not used for the root node, but a valid key id
         * that can be used for a directory needs to be passed to
         * csr1212_new_directory(). */
	csr->root_kv = csr1212_new_directory(CSR1212_KV_ID_VENDOR);
	if (!csr->root_kv) {
		CSR1212_FREE(csr->cache_head);
		CSR1212_FREE(csr);
		return NULL;
	}
	csr->root_kv->refcnt = 1;

	csr->bus_info_data = (u_int32_t *)(csr + 1);
	csr->bus_info_len = bus_info_size;
	csr->ops = ops;
	csr->private = private;
	csr->cache_tail = csr->cache_head;

	return csr;
}



void csr1212_init_local_csr(struct csr1212_csr *csr,
               const u_int32_t *bus_info_data,
			    int max_rom)
{
	csr->max_rom = max_rom;
	memcpy(csr->bus_info_data, bus_info_data, csr->bus_info_len);
}


static struct csr1212_keyval *csr1212_new_keyval(u_int8_t type, u_int8_t key)
{
	struct csr1212_keyval *kv;

	if (key < 0x30 && ((csr1212_key_id_type_map[key] & (1 << type)) == 0))
		return NULL;

	kv = CSR1212_MALLOC(sizeof(*kv));
	if (!kv)
		return NULL;

	kv->key.type = type;
	kv->key.id = key;

	kv->associate = NULL;
	kv->refcnt = 0;

	kv->next = NULL;
	kv->prev = NULL;
	kv->offset = 0;
	kv->valid = 0;
	return kv;
}

struct csr1212_keyval *csr1212_new_immediate(u_int8_t key, u_int32_t value)
{
	struct csr1212_keyval *kv = csr1212_new_keyval(CSR1212_KV_TYPE_IMMEDIATE, key);
	
	if (!kv)
		return NULL;

	kv->value.immediate = value;
	kv->valid = 1;
	return kv;
}

struct csr1212_keyval *csr1212_new_leaf(u_int8_t key, const void *data, size_t data_len)
{
	struct csr1212_keyval *kv = csr1212_new_keyval(CSR1212_KV_TYPE_LEAF, key);

	if (!kv)
		return NULL;
	

	kv->value.leaf.data = CSR1212_MALLOC(data_len);
	if (!kv->value.leaf.data)
	{
		CSR1212_FREE(kv);
		return NULL;
	}

	kv->value.leaf.len = bytes_to_quads(data_len);
	kv->offset = 0;

	if (data)
		memcpy(kv->value.leaf.data, data, data_len);
	kv->valid = 1;
	return kv;
}

struct csr1212_keyval *csr1212_new_csr_offset(u_int8_t key, u_int32_t csr_offset)
{
	struct csr1212_keyval *kv = csr1212_new_keyval(CSR1212_KV_TYPE_CSR_OFFSET, key);

	if (!kv)
		return NULL;

	kv->value.csr_offset = csr_offset;

	kv->offset = 0;
	kv->valid = 1;
	return kv;
}

struct csr1212_keyval *csr1212_new_directory(u_int8_t key)
{
	struct csr1212_keyval *kv = csr1212_new_keyval(CSR1212_KV_TYPE_DIRECTORY, key);

	if (!kv)
		return NULL;

	kv->value.directory.len = 0;
	kv->offset = 0;
	kv->value.directory.dentries_head = NULL;
	kv->value.directory.dentries_tail = NULL;
	kv->valid = 1;
	return kv;
}

int csr1212_associate_keyval(struct csr1212_keyval *kv,
			     struct csr1212_keyval *associate)
{
	if (!kv || !associate)
		return -EINVAL;

	if (kv->key.id == CSR1212_KV_ID_DESCRIPTOR ||
	   (associate->key.id != CSR1212_KV_ID_DESCRIPTOR &&
	    associate->key.id != CSR1212_KV_ID_DEPENDENT_INFO &&
	    associate->key.id != CSR1212_KV_ID_EXTENDED_KEY &&
	    associate->key.id != CSR1212_KV_ID_EXTENDED_DATA &&
	    associate->key.id < 0x30))
		return CSR1212_EINVAL;

	if (kv->key.id == CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID &&
	   associate->key.id != CSR1212_KV_ID_EXTENDED_KEY)
		return CSR1212_EINVAL;

	if (kv->key.id == CSR1212_KV_ID_EXTENDED_KEY &&
	   associate->key.id != CSR1212_KV_ID_EXTENDED_DATA)
		return CSR1212_EINVAL;

	if (associate->key.id == CSR1212_KV_ID_EXTENDED_KEY &&
	   kv->key.id != CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID)
		return CSR1212_EINVAL;

	if (associate->key.id == CSR1212_KV_ID_EXTENDED_DATA &&
	   kv->key.id != CSR1212_KV_ID_EXTENDED_KEY)
		return CSR1212_EINVAL;

	associate->refcnt++;
	kv->associate = associate;

	return CSR1212_SUCCESS;
}

int csr1212_attach_keyval_to_directory(struct csr1212_keyval *dir,
				       struct csr1212_keyval *kv)
{
	struct csr1212_dentry *dentry;
	int assoc_cnt = 0;
	int ret = CSR1212_SUCCESS;
	struct csr1212_keyval *a;

	if (!kv || !dir) {
		return -EINVAL;
	}

	if (dir->key.type != CSR1212_KV_TYPE_DIRECTORY) {
		ret = CSR1212_EINVAL;
		goto error;
	}

	dentry = CSR1212_MALLOC(sizeof(*dentry));
	if (!dentry) {
		ret = CSR1212_ENOMEM;
		goto error;
	}

	dentry->kv = kv;

	for (a = kv->associate; a; a = a->associate)
		assoc_cnt++;

	dir->value.directory.len += assoc_cnt + 1;
	kv->refcnt++;

	dentry->next = NULL;
	dentry->prev = dir->value.directory.dentries_tail;

	if (!dir->value.directory.dentries_head)
		dir->value.directory.dentries_head = dentry;

	if (dir->value.directory.dentries_tail)
		dir->value.directory.dentries_tail->next = dentry;
	dir->value.directory.dentries_tail = dentry;

error:
	return ret;
}

struct csr1212_keyval *csr1212_new_extended_immediate(u_int32_t spec, u_int32_t key,
						      u_int32_t value)
{
	struct csr1212_keyval *kvs, *kvk, *kvv;

	kvs = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID, spec);
	kvk = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_KEY, key);
	kvv = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_DATA, value);

	if (!kvs || !kvk || !kvv) {
		if (kvs)
			free_keyval(kvs);
		if (kvk)
			free_keyval(kvk);
		if (kvv)
			free_keyval(kvv);
		return NULL;
	}

	csr1212_associate_keyval(kvk, kvv);
	csr1212_associate_keyval(kvs, kvk);

	return kvs;
}

struct csr1212_keyval *csr1212_new_extended_leaf(u_int32_t spec, u_int32_t key,
						 const void *data, size_t data_len)
{
	struct csr1212_keyval *kvs, *kvk, *kvv;

	kvs = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID, spec);
	kvk = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_KEY, key);
	kvv = csr1212_new_leaf(CSR1212_KV_ID_EXTENDED_DATA, data, data_len);

	if (!kvs || !kvk || !kvv) {
		if (kvs)
			free_keyval(kvs);
		if (kvk)
			free_keyval(kvk);
		if (kvv)
			free_keyval(kvv);
		return NULL;
	}

	csr1212_associate_keyval(kvk, kvv);
	csr1212_associate_keyval(kvs, kvk);

	return kvs;
}

struct csr1212_keyval *csr1212_new_descriptor_leaf(u_int8_t dtype, u_int32_t specifier_id,
						   const void *data, size_t data_len)
{
	struct csr1212_keyval *kv;
	struct csr1212_leaf *leaf;

	kv = csr1212_new_leaf(CSR1212_KV_ID_DESCRIPTOR, NULL,
			      data_len + CSR1212_DESCRIPTOR_LEAF_OVERHEAD);
	if (!kv)
		return NULL;

	leaf = &kv->value.leaf;

	CSR1212_DESCRIPTOR_LEAF_SET_TYPE(leaf, dtype);
	CSR1212_DESCRIPTOR_LEAF_SET_SPECIFIER_ID(leaf, specifier_id);

	if (data) {
		memcpy(CSR1212_DESCRIPTOR_LEAF_DATA(leaf), data, data_len);
	}

	return kv;
}


struct csr1212_keyval *csr1212_new_textual_descriptor_leaf(u_int8_t cwidth,
							   u_int16_t cset,
							   u_int16_t language,
							   const void *data,
							   size_t data_len)
{
	struct csr1212_keyval *kv;
	struct csr1212_leaf *leaf;
	char *lstr;

	kv = csr1212_new_descriptor_leaf(0, 0, NULL, data_len +
					 CSR1212_TEXTUAL_DESCRIPTOR_LEAF_OVERHEAD);
	if (!kv)
		return NULL;

	leaf = &kv->value.leaf;

	CSR1212_TEXTUAL_DESCRIPTOR_LEAF_SET_WIDTH(leaf, cwidth);
	CSR1212_TEXTUAL_DESCRIPTOR_LEAF_SET_CHAR_SET(leaf, cset);
	CSR1212_TEXTUAL_DESCRIPTOR_LEAF_SET_LANGUAGE(leaf, language);

	lstr = (char*)CSR1212_TEXTUAL_DESCRIPTOR_LEAF_DATA(leaf);

	/* make sure last quadlet is zeroed out */
	*((u_int32_t*)&(lstr[(data_len - 1) & ~0x3])) = 0;

	/* don't copy the NUL terminator */
	memcpy(lstr, data, data_len);

	return kv;
}

static int csr1212_check_minimal_ascii(const char *s)
{
	static const char minimal_ascii_table[] = {
		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x07,
		0x00, 0x00, 0x0a, 0x00, 0x0C, 0x0D, 0x00, 0x00,
		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
		0x20, 0x21, 0x22, 0x00, 0x00, 0x25, 0x26, 0x27,
		0x28, 0x29, 0x2a, 0x2b, 0x2c, 0x2d, 0x2e, 0x2f,
		0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37,
		0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x3d, 0x3e, 0x3f,
		0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47,
		0x48, 0x49, 0x4a, 0x4b, 0x4c, 0x4d, 0x4e, 0x4f,
		0x50, 0x51, 0x52, 0x53, 0x54, 0x55, 0x56, 0x57,
		0x58, 0x59, 0x5a, 0x00, 0x00, 0x00, 0x00, 0x5f,
		0x00, 0x61, 0x62, 0x63, 0x64, 0x65, 0x66, 0x67,
		0x68, 0x69, 0x6a, 0x6b, 0x6c, 0x6d, 0x6e, 0x6f,
		0x70, 0x71, 0x72, 0x73, 0x74, 0x75, 0x76, 0x77,
		0x78, 0x79, 0x7a, 0x00, 0x00, 0x00, 0x00, 0x00,
	};
	for (; *s; s++) {
		if (minimal_ascii_table[*s & 0x7F] != *s)
			return -1; /* failed */
	}
	/* String conforms to minimal-ascii, as specified by IEEE 1212,
	 * par. 7.4 */
	return 0;
}

struct csr1212_keyval *csr1212_new_string_descriptor_leaf(const char *s)
{
	/* Check if string conform to minimal_ascii format */
	if (csr1212_check_minimal_ascii(s))
		return NULL;

	/* IEEE 1212, par. 7.5.4.1  Textual descriptors (minimal ASCII) */
	return csr1212_new_textual_descriptor_leaf(0, 0, 0, s, strlen(s));
}

struct csr1212_keyval *csr1212_new_icon_descriptor_leaf(u_int32_t version,
							u_int8_t palette_depth,
							u_int8_t color_space,
							u_int16_t language,
							u_int16_t hscan,
							u_int16_t vscan,
							u_int32_t *palette,
							u_int32_t *pixels)
{
	static const int pd[4] = { 0, 4, 16, 256 };
	static const int cs[16] = { 4, 2 };
	struct csr1212_keyval *kv;
	struct csr1212_leaf *leaf;
	int palette_size = pd[palette_depth] * cs[color_space];
	int pixel_size = (hscan * vscan + 3) & ~0x3;

	if ((palette_depth && !palette) || !pixels)
		return NULL;

	kv = csr1212_new_descriptor_leaf(1, 0, NULL,
					 palette_size + pixel_size +
					 CSR1212_ICON_DESCRIPTOR_LEAF_OVERHEAD);
	if (!kv)
		return NULL;

	leaf = &kv->value.leaf;

	CSR1212_ICON_DESCRIPTOR_LEAF_SET_VERSION(leaf, version);
	CSR1212_ICON_DESCRIPTOR_LEAF_SET_PALETTE_DEPTH(leaf, palette_depth);
	CSR1212_ICON_DESCRIPTOR_LEAF_SET_COLOR_SPACE(leaf, color_space);
	CSR1212_ICON_DESCRIPTOR_LEAF_SET_LANGUAGE(leaf, language);
	CSR1212_ICON_DESCRIPTOR_LEAF_SET_HSCAN(leaf, hscan);
	CSR1212_ICON_DESCRIPTOR_LEAF_SET_VSCAN(leaf, vscan);

	if (palette_size)
		memcpy(CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE(leaf), palette,
		       palette_size);

	memcpy(CSR1212_ICON_DESCRIPTOR_LEAF_PIXELS(leaf), pixels, pixel_size);

	return kv;
}

struct csr1212_keyval *csr1212_new_modifiable_descriptor_leaf(u_int16_t max_size,
							      u_int64_t address)
{
	struct csr1212_keyval *kv;

	/* IEEE 1212, par. 7.5.4.3  Modifiable descriptors */
	kv = csr1212_new_leaf(CSR1212_KV_ID_MODIFIABLE_DESCRIPTOR, NULL, sizeof(u_int64_t));
	if(!kv)
		return NULL;

	CSR1212_MODIFIABLE_DESCRIPTOR_SET_MAX_SIZE(&kv->value.leaf, max_size);
	CSR1212_MODIFIABLE_DESCRIPTOR_SET_ADDRESS_HI(&kv->value.leaf, address);
	CSR1212_MODIFIABLE_DESCRIPTOR_SET_ADDRESS_LO(&kv->value.leaf, address);
        
	return kv;
}

static int csr1212_check_keyword(const char *s)
{
	for (; *s; s++) {

		if (('A' <= *s) && (*s <= 'Z'))
			continue;
		if (('0' <= *s) && (*s <= '9'))
			continue;
		if (*s == '-')
			continue;

		return -1; /* failed */
	}
	/* String conforms to keyword, as specified by IEEE 1212,
	 * par. 7.6.5 */
	return CSR1212_SUCCESS;
}

struct csr1212_keyval *csr1212_new_keyword_leaf(int strc, const char *strv[])
{
	struct csr1212_keyval *kv;
	char *buffer;
	int i, data_len = 0;

	/* Check all keywords to see if they conform to restrictions:
	 * Only the following characters is allowed ['A'..'Z','0'..'9','-']
	 * Each word is zero-terminated.
	 * Also calculate the total length of the keywords.
	 */
	for (i = 0; i < strc; i++) {
		if (!strv[i] || csr1212_check_keyword(strv[i])) {
			return NULL;
		}
		data_len += strlen(strv[i]) + 1; /* Add zero-termination char. */
	}

	/* IEEE 1212, par. 7.6.5 Keyword leaves */
	kv = csr1212_new_leaf(CSR1212_KV_ID_KEYWORD, NULL, data_len);
	if (!kv)
		return NULL;

	buffer = (char *)kv->value.leaf.data;

	/* make sure last quadlet is zeroed out */
	*((u_int32_t*)&(buffer[(data_len - 1) & ~0x3])) = 0;
	
	/* Copy keyword(s) into leaf data buffer */
	for (i = 0; i < strc; i++) {
		int len = strlen(strv[i]) + 1;
		memcpy(buffer, strv[i], len);
		buffer += len;
	}
	return kv;
}


/* Destruction Routines */

int csr1212_detach_keyval_from_directory(struct csr1212_keyval *dir,
					 struct csr1212_keyval *kv)
{
	struct csr1212_dentry *dentry;
	struct csr1212_keyval *a = kv;

	if (dir->key.type != CSR1212_KV_TYPE_DIRECTORY)
		return CSR1212_EINVAL;

	dentry = csr1212_find_keyval(dir, kv);
	
	if (!dentry)
		return CSR1212_ENOENT;

	if (dentry->prev)
		dentry->prev->next = dentry->next;
	if (dentry->next)
		dentry->next->prev = dentry->prev;
	if (dir->value.directory.dentries_head == dentry)
		dir->value.directory.dentries_head = dentry->next;
	if (dir->value.directory.dentries_tail == dentry)
		dir->value.directory.dentries_tail = dentry->prev;

	CSR1212_FREE(dentry);

	while (a) {
		dir->value.directory.len--;
		a = a->associate;
	}
	kv->refcnt--;

	return CSR1212_SUCCESS;
}


void csr1212_disassociate_keyval(struct csr1212_keyval *kv)
{
	if (kv->associate)
		kv->associate->refcnt--;

	kv->associate = NULL;
}


/* This function actually frees the keyval memory if the keyval's refcnt is
 * zero, otherwise it just exits.  If the keyval's refcnt is not zero, then it
 * is also part of another directory so it cannot be freed. */
static inline void free_keyval(struct csr1212_keyval *kv)
{
	if (kv->key.type == CSR1212_KV_TYPE_LEAF)
		CSR1212_FREE(kv->value.leaf.data);

	CSR1212_FREE(kv);
}

/* This function is used to free the memory taken by a keyval.  If the given
 * keyval is a directory type, then any keyvals contained in that directory
 * will be destroyed as well.  By means of list manipulation, this routine
 * will descend a directory structure in a non-recursive manner. */
int csr1212_destroy_keyval(struct csr1212_keyval *kv)
{
	struct csr1212_keyval *a1, *a2;
	struct csr1212_dentry dentry;
	struct csr1212_dentry *head, *tail, *d;

	if (!kv) 
		return CSR1212_EINVAL;

	if (kv->refcnt > 0)
		return CSR1212_EBUSY;

	dentry.kv = kv;
	dentry.next = NULL;
	dentry.prev = NULL;

	head = &dentry;
	tail = head;

	while (head) {
		if (head->kv->refcnt == 0) {
			/* If the current entry is a directory, then move all
			 * the entries to the destruction list. */
			if (head->kv->key.type == CSR1212_KV_TYPE_DIRECTORY) {
				tail->next = head->kv->value.directory.dentries_head;
				head->kv->value.directory.dentries_head->prev =
					tail;
				tail = head->kv->value.directory.dentries_tail;
				head->kv->value.directory.len = 0;

				for (d = head->kv->value.directory.dentries_head;
				     d; d = d->next)
					d->kv->refcnt--;
			}

			/* Don't forget about associated keyvals */
			a1 = head->kv->associate;
			csr1212_disassociate_keyval(head->kv);

			while (a1) {
				csr1212_disassociate_keyval(a1);
				
				a2 = a1->associate;
				if (a1->refcnt == 0) {
					/* If the current associate entry is a
					 * directory, then move all the
					 * entries to the destruction list. */
					if (a1->key.type == CSR1212_KV_TYPE_DIRECTORY) {
						tail->next = head->kv->value.directory.dentries_head;
						head->kv->value.directory.dentries_head->prev =
							tail;
						tail = head->kv->value.directory.dentries_tail;
						head->kv->value.directory.len = 0;

						for (d = head->kv->value.directory.dentries_head;
						     d; d = d->next)
							d->kv->refcnt--;
					}
					free_keyval(a1);
				}
				a1 = a2;
			}
			free_keyval(head->kv);
		}

		head = head->next;
		if (head) {
			if (head->prev && head->prev != &dentry)
				CSR1212_FREE(head->prev);
			head->prev = NULL;
		} else if (tail != &dentry)
			CSR1212_FREE(tail);
	}
	return CSR1212_SUCCESS;
}


void csr1212_destroy_csr(struct csr1212_csr *csr)
{
	struct csr1212_csr_rom_cache *c, *oc;
	struct csr1212_cache_region *cr, *ocr;

	csr1212_destroy_keyval(csr->root_kv);

	c = csr->cache_head;
	while (c) {
		oc = c;
		cr = c->filled_head;
		while (cr) {
			ocr = cr;
			cr = cr->next;
			CSR1212_FREE(ocr);
		}
		c = c->next;
		CSR1212_FREE(oc);
	}

	CSR1212_FREE(csr);
}



/* CSR Image Creation */

static struct csr1212_csr_rom_cache *
csr1212_append_new_cache(struct csr1212_csr *csr, size_t romsize)
{
	struct csr1212_csr_rom_cache *cache;
	u_int64_t csr_addr;

	/* ROM size must be a multiple of csr->max_rom */
    if (romsize % csr->max_rom)   /* romsize is in bytes */
		romsize += csr->max_rom - (romsize % csr->max_rom);

	csr_addr = csr->ops->allocate_addr_range(romsize, csr->max_rom);
	if (csr_addr == ~0ULL) {
		return NULL;
	}
	if (csr_addr < CSR1212_REGISTER_SPACE_BASE) {
		return NULL;
	}

	cache = csr1212_rom_cache_malloc(csr_addr - CSR1212_REGISTER_SPACE_BASE, romsize);
	if (!cache) {
		csr->ops->release_addr(csr_addr);
		return NULL;
	}

	cache->ext_rom = csr1212_new_keyval(CSR1212_KV_TYPE_LEAF, CSR1212_KV_ID_EXTENDED_ROM);
	if (!cache->ext_rom) {
		csr->ops->release_addr(csr_addr);
		CSR1212_FREE(cache);
		return NULL;
	}
	csr1212_attach_keyval_to_directory(csr->root_kv, cache->ext_rom);
	cache->ext_rom->offset = csr_addr - CSR1212_REGISTER_SPACE_BASE;
	cache->ext_rom->value.leaf.len = 0;

	/* Add cache to tail of cache list */
	cache->prev = csr->cache_tail;
	csr->cache_tail->next = cache;
	csr->cache_tail = cache;
	return cache;
}

static int csr1212_generate_layout_subdir(struct csr1212_csr *csr,
					  struct csr1212_keyval **layout_tail,
					  struct csr1212_dentry *dhead)
{
	struct csr1212_dentry *dentry;
	struct csr1212_keyval *dkv;
	struct csr1212_keyval *last_extkey_spec = NULL;
	struct csr1212_keyval *last_extkey = NULL;
	int num_entries = 0;

	for (dentry = dhead; dentry; dentry = dentry->next) {

		for (dkv = dentry->kv; dkv; dkv = dkv->associate) {

			/* Special Case: Extended Key Specifier_ID */
			if (dkv->key.id == CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID) {
				if (last_extkey_spec == NULL) {
					last_extkey_spec = dkv;
				} else if (dkv->value.immediate != last_extkey_spec->value.immediate) {
					last_extkey_spec = dkv;
				} else {
					continue;
				}
			/* Special Case: Extended Key */
			} else if (dkv->key.id == CSR1212_KV_ID_EXTENDED_KEY) {
				if (last_extkey == NULL) {
					last_extkey = dkv;
				} else if (dkv->value.immediate != last_extkey->value.immediate) {
					last_extkey = dkv;
				} else {
					continue;
				}
			}

			num_entries += 1;

			switch(dkv->key.type) {
			default:
			case CSR1212_KV_TYPE_IMMEDIATE:
			case CSR1212_KV_TYPE_CSR_OFFSET:
				continue;
			case CSR1212_KV_TYPE_LEAF:
			case CSR1212_KV_TYPE_DIRECTORY:
				/* Remove from list */
				if (dkv->prev)
					dkv->prev->next = dkv->next;
				if (dkv->next)
					dkv->next->prev = dkv->prev;
				if (dkv == *layout_tail)
					*layout_tail = dkv->prev;

				/* Special case: Extended ROM leafs */
				if (dkv->key.id == CSR1212_KV_ID_EXTENDED_ROM) {
					dkv->value.leaf.len = 0; /* initialize to zero */
					/* Don't add Extended ROM leafs in the layout list,
					 * they are handled differently. */
					break;
				}

				/* Add to tail of list */
				dkv->next = NULL;
				dkv->prev = *layout_tail;
				(*layout_tail)->next = dkv;
				*layout_tail = dkv;
				break;
			}
		}
	}
	return num_entries;
}

static int csr1212_generate_layout_list(struct csr1212_csr *csr)
{
	struct csr1212_csr_rom_cache *cache = csr->cache_head;
	struct csr1212_keyval *layout_tail = csr->root_kv;
	struct csr1212_keyval *kv;

	for (kv = csr->root_kv; kv; kv = kv->next) {

		int kv_len = 0;
		switch(kv->key.type) {
		default:
		case CSR1212_KV_TYPE_IMMEDIATE:
		case CSR1212_KV_TYPE_CSR_OFFSET:
			/* Should never get here */
			break; /* GDB breakpoint */
		case CSR1212_KV_TYPE_LEAF:
			kv_len = quads_to_bytes(kv->value.leaf.len + 1);
			break;
		case CSR1212_KV_TYPE_DIRECTORY:
			/* We calculate the directory length here. Since
			 * Extended key entries can differ wildly, it is very
			 * difficult to calculate it before this point. */
			kv->value.directory.len =
				csr1212_generate_layout_subdir(csr, &layout_tail,
					kv->value.directory.dentries_head);
			kv_len = quads_to_bytes(kv->value.directory.len + 1);
			break;
		}

		/* Allocate new cache regions (as needed) */
		if ((cache->len + kv_len) >= cache->size) {
			if (!cache->next) {
				csr1212_append_new_cache(csr, CSR1212_EXTENED_ROM_SIZE);
				if (!cache->next) {
					return CSR1212_ENOMEM;
				}
			}
			cache = cache->next;
			cache->len = sizeof(u_int32_t);
		}
		cache->len += kv_len;
	}
	return CSR1212_SUCCESS;
}

static int csr1212_generate_tree_subdir(struct csr1212_dentry *dhead,
					u_int32_t kv_offset,
					u_int32_t *data_buffer)
{
	struct csr1212_dentry *dentry;
	struct csr1212_keyval *last_extkey_spec = NULL;
	struct csr1212_keyval *last_extkey = NULL;
	int index = 0;

	for (dentry = dhead; dentry; dentry = dentry->next) {
		struct csr1212_keyval *a;

		for (a = dentry->kv; a; a = a->associate) {
			int value = 0;

			/* Special Case: Extended Key Specifier_ID */
			if (a->key.id == CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID) {
				if (last_extkey_spec == NULL) {
					last_extkey_spec = a;
				} else if (a->value.immediate != last_extkey_spec->value.immediate) {
					last_extkey_spec = a;
				} else {
					continue;
				}
			/* Special Case: Extended Key */
			} else if (a->key.id == CSR1212_KV_ID_EXTENDED_KEY) {
				if (last_extkey == NULL) {
					last_extkey = a;
				} else if (a->value.immediate != last_extkey->value.immediate) {
					last_extkey = a;
				} else {
					continue;
				}
			}

			switch(a->key.type) {
			case CSR1212_KV_TYPE_IMMEDIATE:
				value = a->value.immediate;
				break;
			case CSR1212_KV_TYPE_CSR_OFFSET:
				value = a->value.csr_offset;
				break;
			case CSR1212_KV_TYPE_LEAF:
			case CSR1212_KV_TYPE_DIRECTORY:
				value = a->offset;
				value -= kv_offset + quads_to_bytes(1+index);
				//assert((value > 0), "*** WARNING: Negative offset detected!\n");
				value = bytes_to_quads(value);
				break;
			default:
				/* Should never get here */
				break; /* GDB breakpoint */
			}

			value |= (a->key.id & CSR1212_KV_KEY_ID_MASK) << CSR1212_KV_KEY_SHIFT;
			value |= (a->key.type & CSR1212_KV_KEY_TYPE_MASK) <<
				(CSR1212_KV_KEY_SHIFT + CSR1212_KV_KEY_TYPE_SHIFT);
			data_buffer[index++] = CSR1212_CPU_TO_BE32(value);
		}
	}
	return index;
}


void csr1212_generate_tree_image(struct csr1212_csr_rom_cache *cache)
{
	struct csr1212_keyval *kv;
	struct csr1212_keyval_img *kvi;
	int len;

	/* Go through the list backward so that when done, the correct CRC
	 * will be calculated for the Extended ROM areas. */
	for (kv = cache->layout_tail; kv != cache->layout_head->prev; kv = kv->prev) {

		kvi = (struct csr1212_keyval_img *)
			(cache->data + bytes_to_quads(kv->offset - cache->offset));

		switch(kv->key.type) {
		default:
		case CSR1212_KV_TYPE_IMMEDIATE:
		case CSR1212_KV_TYPE_CSR_OFFSET:
			/* Should never get here */
			break; /* GDB breakpoint */

		case CSR1212_KV_TYPE_LEAF:
			/* Don't copy over Extended ROM areas, they are
			 * already filled out! */
			if (kv->key.id != CSR1212_KV_ID_EXTENDED_ROM)
				memcpy(kvi->data, kv->value.leaf.data,
				       quads_to_bytes(kv->value.leaf.len));

			kvi->length = CSR1212_CPU_TO_BE16(kv->value.leaf.len);
			kvi->crc = csr1212_crc16_be(kvi->data, kv->value.leaf.len);
			break;

		case CSR1212_KV_TYPE_DIRECTORY:
			len = csr1212_generate_tree_subdir(
					kv->value.directory.dentries_head,
					kv->offset, (u_int32_t *)&kvi->data);
			//assert(len == kv->value.directory.len, "*** WARNING: directory lengths differ\n");
			kvi->length = CSR1212_CPU_TO_BE16(kv->value.directory.len);
			kvi->crc = csr1212_crc16_be(kvi->data, kv->value.directory.len);
			break;
		}


	}

}

int csr1212_generate_csr_image(struct csr1212_csr *csr)
{
	struct csr1212_bus_info_block_img *bi;
	struct csr1212_csr_rom_cache *cache;
	struct csr1212_dentry *dentry;
	struct csr1212_keyval *kv;
	int ret;

do_cache_layout:
	/* Layout tree in the correct order. */
	ret = csr1212_generate_layout_list(csr);
	if (ret != CSR1212_SUCCESS)
		goto fail;

	/* Calculate offsets for each keyval entry. */
	cache = csr->cache_head;
	cache->len = sizeof(u_int32_t) + csr->bus_info_len;
	cache->layout_head = csr->root_kv;
	cache->layout_tail = csr->root_kv;

	for (kv = csr->root_kv; kv; kv = kv->next) {

		int kv_len = 0;
		switch(kv->key.type) {
		default:
		case CSR1212_KV_TYPE_IMMEDIATE:
		case CSR1212_KV_TYPE_CSR_OFFSET:
			/* Should never get here */
			break; /* GDB breakpoint */
		case CSR1212_KV_TYPE_LEAF:
			kv_len = quads_to_bytes(kv->value.leaf.len + 1);
			break;
		case CSR1212_KV_TYPE_DIRECTORY:
			kv_len = quads_to_bytes(kv->value.directory.len + 1);
			break;
		}

		if ((cache->len + kv_len) >= cache->size) {

			/* Check if we need to allocate a new region */
			if (!cache->next) {
				/* Allocate a new extended ROM region */
				csr1212_append_new_cache(csr, CSR1212_EXTENED_ROM_SIZE);
				if (!cache->next) {
					ret = CSR1212_ENOMEM;
					goto fail;
				}

				/* Check if the last item in the Config ROM
				 * space still fits. */
				if ((csr->cache_head->len + sizeof(u_int32_t)) > csr->cache_head->size) {
					/* The last item does not fit, need
					 * to re-layout all the ROM areas */
					goto do_cache_layout;
				}
			}

			/* Advance to next cache entry */
			cache = cache->next;

			if (cache->ext_rom) {
				struct csr1212_keyval *ekv = cache->ext_rom;

				/* Remove ext_rom from layout list */
				if (ekv->prev)
					ekv->prev->next = ekv->next;
				if (cache->ext_rom->next)
					ekv->next->prev = ekv->prev;

				/* Insert ext_rom before kv in layout list */
				if (kv->prev)
					kv->prev->next = ekv;
				ekv->next = kv;
				ekv->prev = kv->prev;
				kv->prev = ekv;

				/* Initialize cache layout head pointer */
				cache->layout_head = ekv;
			} else {
				cache->layout_head = kv;
			}

			/* Initialize cache length (includes leaf header) */
			cache->len = sizeof(u_int32_t);
		}

		/* Add keyval to the extended ROM region */
		kv->offset = cache->offset + cache->len;
		cache->layout_tail = kv;
		cache->len += kv_len;
	}

	/* Generate the ROM images */

	cache = csr->cache_head;

	bi = (struct csr1212_bus_info_block_img*)cache->data;
	memcpy(bi->data, csr->bus_info_data, csr->bus_info_len);
	bi->length = bytes_to_quads(csr->bus_info_len);
	bi->crc_length = bi->length;
	bi->crc = csr1212_crc16_be(bi->data, bi->crc_length);

	for (cache = csr->cache_tail; cache; cache = cache->prev) {

		/* Only Extended ROM caches should have this set. */
		if (cache->ext_rom) {
			int leaf_size = cache->len;

			/* Make sure the Extended ROM leaf is a
			 * multiple of max_rom in size. */
			if (leaf_size % csr->max_rom)
				leaf_size += csr->max_rom - (leaf_size % csr->max_rom);

			/* Subtract leaf header */
			leaf_size -= sizeof(u_int32_t);

			/* Update the Extended ROM leaf length */
			cache->ext_rom->value.leaf.len = bytes_to_quads(leaf_size);
			//cache->ext_rom->offset = cache->offset;
		}

		/* Zero out the unused ROM region */
		memset(cache->data + bytes_to_quads(cache->len), 0x00,
		       cache->size - cache->len);

		/* Copy the data into the cache buffer */
		csr1212_generate_tree_image(cache);
	}

	return CSR1212_SUCCESS;

fail:
	for (dentry = csr->root_kv->value.directory.dentries_head;
	     dentry; dentry = dentry->next) {
		if (dentry->kv->key.id == CSR1212_KV_ID_EXTENDED_ROM) {
			if (dentry->kv->offset)
				csr->ops->release_addr(dentry->kv->offset);
			csr1212_detach_keyval_from_directory(csr->root_kv, dentry->kv);
			csr1212_destroy_keyval(dentry->kv);
		}
	}

	csr->cache_tail = csr->cache_head;
	cache = csr->cache_head->next;
	while (cache) {
		struct csr1212_csr_rom_cache *oc = cache;
		
		csr1212_destroy_keyval(cache->ext_rom);
		cache = cache->next;
		CSR1212_FREE(oc);
	}
	csr->cache_head->next = NULL;
	csr->cache_head->ext_rom = NULL;
	csr->cache_head->len = 0;

	return ret;
}


int csr1212_read(struct csr1212_csr *csr, u_int32_t offset, void *buffer, u_int32_t len)
{
	struct csr1212_csr_rom_cache *cache;

	for (cache = csr->cache_head; cache; cache = cache->next) {
		if (offset >= cache->offset &&
		    (offset + len) < (cache->offset + cache->size)) {
			memcpy(buffer,
			       &cache->data[bytes_to_quads(offset - cache->offset)],
			       len);
			return CSR1212_SUCCESS;
		}
	}
	return CSR1212_ENOENT;
}



/* Parse a chunk of data as a Config ROM */

static int csr1212_parse_bus_info_block(struct csr1212_csr *csr,
					size_t bus_info_len)
{
	struct csr1212_bus_info_block_img *bi;
	struct csr1212_cache_region *cr;

	/* IEEE 1212 says that the entire bus info block should be readable in
	 * a single transaction regardless of the max_rom value. */
	if (csr->ops->bus_read(csr, CSR1212_CONFIG_ROM_SPACE_BASE,
			       bus_info_len + 4, csr->cache_head->data)) {
		/* Unfortunately, that is not always the case so we must read
		 * it 1 quadlet at a time. */
		int i;
		for (i = 0; i < bus_info_len; i += sizeof(csr1212_quad_t))
			csr->ops->bus_read(csr, CSR1212_CONFIG_ROM_SPACE_BASE + i,
					   sizeof(csr1212_quad_t),
					   &csr->cache_head->data[bytes_to_quads(i)]);
	}

	bi = (struct csr1212_bus_info_block_img*)csr->cache_head->data;
	if (bytes_to_quads(bus_info_len) != bi->length)
		return CSR1212_EINVAL;

	if (csr1212_crc16_be(bi->data, bi->crc_length) != bi->crc)
		return CSR1212_EINVAL;

	cr = CSR1212_MALLOC(sizeof(struct csr1212_cache_region));
	if (!cr)
		return CSR1212_ENOMEM;

	cr->offset_start = 0;
	cr->offset_end = bus_info_len;

	csr->cache_head->filled_head = cr;
	csr->cache_head->filled_tail = cr;

	csr->bus_info_len = quads_to_bytes(bi->length + 1);

	return CSR1212_SUCCESS;
}

static inline int parse_keyval(struct csr1212_csr *csr,
			       struct csr1212_keyval_img *kvi,
			       struct csr1212_keyval *kv,
			       struct csr1212_csr_rom_cache *cache)
{
	int i;
	int ret = CSR1212_SUCCESS;
	u_int16_t crc;
	int kvi_len = CSR1212_BE16_TO_CPU(kvi->length);

	crc = csr1212_crc16_be(kvi->data, kvi_len);
	if (crc != kvi->crc) {
		ret = CSR1212_EINVAL;
		goto fail;
	}

	switch(kv->key.type) {
	case CSR1212_KV_TYPE_DIRECTORY:
		for (i = 0; i < kvi_len; i++) {
			struct csr1212_keyval *k;
			csr1212_quad_t ki = kvi->data[i];
			u_int32_t offset;

			switch(CSR1212_KV_KEY_TYPE(ki)) {
			case CSR1212_KV_TYPE_IMMEDIATE:
				k = csr1212_new_keyval(CSR1212_KV_KEY_TYPE(ki),
						       CSR1212_KV_KEY_ID(ki));
				if (!k) {
					ret = CSR1212_ENOMEM;
					goto fail;
				}
				break;

			case CSR1212_KV_TYPE_CSR_OFFSET:
				k = csr1212_new_csr_offset(CSR1212_KV_KEY_ID(ki),
							   CSR1212_KV_VAL(ki));
				if (!k) {
					ret = CSR1212_ENOMEM;
					goto fail;
				}
				break;

			default:
				/* Compute the offset from 0xffff f000 0000. */
				offset = CSR1212_KV_VAL(ki) + kv->offset + i;

				k = csr1212_find_keyval_offset(cache->layout_head,
							       offset);
				if (!k) {
					k = csr1212_new_keyval(CSR1212_KV_KEY_TYPE(ki),
							       CSR1212_KV_KEY_ID(ki));
					if (!k) {
						ret = CSR1212_ENOMEM;
						goto fail;
					}
					k->offset = offset;

					k->prev = cache->layout_tail;
					k->next = NULL;
					if (cache->layout_tail)
						cache->layout_tail->next = k;
					cache->layout_tail = k;

					if (k->key.id == CSR1212_KV_ID_EXTENDED_ROM) {
						struct csr1212_csr_rom_cache *nc;
						csr1212_quad_t q;

						csr->ops->bus_read(csr,
								   CSR1212_REGISTER_SPACE_BASE +
								   offset,
								   sizeof(csr1212_quad_t),
								   &q);

						k->value.leaf.len = 
							quads_to_bytes(CSR1212_BE32_TO_CPU(q) >> 16);

						nc = csr1212_rom_cache_malloc(offset,
									      k->value.leaf.len);
						cache->next = nc;
						nc->prev = cache;
						csr->cache_tail = nc;
						cache->filled_head =
							CSR1212_MALLOC(sizeof(struct csr1212_cache_region));
						if (!cache->filled_head) {
							free_keyval(k);
							ret = CSR1212_ENOMEM;
							goto fail;
						}

						cache->filled_head->offset_start = 0;
						cache->filled_head->offset_end = sizeof(csr1212_quad_t);
						cache->filled_tail = cache->filled_head;
						cache->filled_head->next = NULL;
						cache->filled_head->prev = NULL;
						cache->data[0] = q;
					}
				}
			}
			ret = csr1212_attach_keyval_to_directory(kv, k);
			if (ret) {
				free_keyval(k);
				goto fail;
			}
		}
		break;

	case CSR1212_KV_TYPE_LEAF:
		if (kv->key.id == CSR1212_KV_ID_EXTENDED_ROM) {
			kv->value.leaf.data = cache->data;
		} else {
			kv->value.leaf.data = CSR1212_MALLOC(quads_to_bytes(kvi_len));
			if (!kv->value.leaf.data)
			{
				ret = CSR1212_ENOMEM;
				goto fail;
			}

			kv->value.leaf.len = kvi_len;
			memcpy(kv->value.leaf.data, kvi->data, quads_to_bytes(kvi_len));
		}
		break;
	}

	kv->valid = 1;

fail:
	return ret;
}


int _csr1212_read_keyval(struct csr1212_csr *csr, struct csr1212_keyval *kv)
{
	struct csr1212_cache_region *cr = NULL;
	struct csr1212_cache_region *pcr = NULL;
	struct csr1212_cache_region *ncr;
	struct csr1212_keyval_img *kvi;
	struct csr1212_csr_rom_cache *cache;
	u_int64_t addr;
	u_int32_t *cache_ptr;

	/* Search cache in case data has already been read */

	for (cache = csr->cache_head; cache; cache = cache->next) {
		for (cr = cache->filled_head, pcr = cr->prev; cr;
		     pcr = cr, cr = cr->next) {

			if ((kv->offset >= cr->offset_start) &&
			    (kv->offset < cr->offset_end)) {
				break;
			} else if ((!pcr || kv->offset >= pcr->offset_end) &&
				   kv->offset < cr->offset_start) {

				if (pcr && pcr->offset_end == (kv->offset & ~(csr->max_rom - 1))) {
					cr = pcr;
				} else {
					cr = CSR1212_MALLOC(sizeof(struct csr1212_cache_region));
					if (!cr)
						return CSR1212_ENOMEM;

					cr->offset_start = kv->offset & ~(csr->max_rom - 1);
					cr->offset_end = cr->offset_start;

					cr->next = pcr->next;
					if (pcr->next)
						cr->prev = pcr->next->prev;
					pcr->next = cr;
				}
				break;
			}
		}
		if (cr)
			break;
	}

	/* Should never happen */
	if (!cr || !cache)
		return CSR1212_EINVAL;

	kvi = (struct csr1212_keyval_img*)(&cache->data[bytes_to_quads(kv->offset)]);

	while ((CSR1212_BE16_TO_CPU(kvi->length) + kv->offset) > (cr->offset_end - 1)) {
		cache_ptr = cache->data + (cr->offset_end & ~(csr->max_rom - 1));

		/* align the read operation based on the max_rom */
		addr = CSR1212_CONFIG_ROM_SPACE_BASE +
			(cr->offset_end & ~(csr->max_rom - 1));

		if (csr->ops->bus_read(csr, addr, csr->max_rom, cache_ptr)) {
			if (csr->max_rom == 4)
				/* We've got problems! */
				return CSR1212_EIO;

			/* Apperently the max_rom value was a lie, set it to
			 * do quadlet reads and try again. */
			csr->max_rom = 4;
			continue;
		}

		cr->offset_end += csr->max_rom;

		ncr = cr->next;

		if (ncr && (cr->offset_end >= ncr->offset_start)) {
			/* consolidate region entries */
			ncr->offset_start = cr->offset_start;

			if (cr->prev)
				cr->prev->next = cr->next;
			if (cache->filled_head == cr)
				cache->filled_head = ncr;
			if (cache->filled_tail == cr)
				cache->filled_tail = pcr;
			CSR1212_FREE(cr);
			cr = ncr;
		}
	}

	return parse_keyval(csr, kvi, kv, cache);
}



int csr1212_parse_csr(struct csr1212_csr *csr, size_t bus_info_len)
{
	static const int mr_map[] = { 4, 64, 1024, 0 };

	if (!csr->ops->bus_read)
		return CSR1212_EINVAL;

	csr1212_parse_bus_info_block(csr, bus_info_len);

	if (!csr->ops->get_max_rom)
		csr->max_rom = mr_map[0];	/* default value */
	else
		csr->max_rom = mr_map[csr->ops->get_max_rom(csr->bus_info_data)];

	csr->cache_head->layout_head = csr->root_kv;
	csr->cache_head->layout_tail = csr->root_kv;

	csr->root_kv->offset = bus_info_len;

	return CSR1212_SUCCESS;
}

--Boundary-00=_61SC/vUfYwJDyiD
Content-Type: text/x-chdr;
  charset="utf-8";
  name="csr1212.h"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="csr1212.h"

/*
 * csr1212.h -- IEEE 1212 Control and Status Register support for Linux
 * 
 * Copyright (C) 2003 Francois Retief <fgretief@sun.ac.za>
 *                    Steve Kinneberg <kinnebergsteve@acmsystems.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software Foundation,
 * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#ifndef __CSR1212_H__
#define __CSR1212_H__


/* Compatibility layer */
#ifdef __KERNEL__

#include <linux/types.h>
#include <linux/slab.h>
#include <linux/interrupt.h>

#define CSR1212_MALLOC(size)		kmalloc((size), in_interrupt() ? GFP_ATOMIC : GFP_KERNEL)
#define CSR1212_FREE(ptr)		kfree(ptr)
#define CSR1212_BE16_TO_CPU(quad)	be16_to_cpu(quad)
#define CSR1212_CPU_TO_BE16(quad)	cpu_to_be16(quad)
#define CSR1212_BE32_TO_CPU(quad)	be32_to_cpu(quad)
#define CSR1212_CPU_TO_BE32(quad)	cpu_to_be32(quad)
#define CSR1212_BE64_TO_CPU(quad)	be64_to_cpu(quad)
#define CSR1212_CPU_TO_BE64(quad)	cpu_to_be64(quad)

#include <linux/errno.h>
#define CSR1212_SUCCESS (0)
#define CSR1212_EINVAL	(-EINVAL)
#define CSR1212_ENOMEM	(-ENOMEM)
#define CSR1212_ENOENT	(-ENOENT)
#define CSR1212_EIO	(-EIO)
#define CSR1212_EBUSY	(-EBUSY)

#else	/* Userspace */

#include <sys/types.h>
#include <malloc.h>
#define CSR1212_MALLOC(size)		malloc(size)
#define CSR1212_FREE(ptr)		free(ptr)
#include <endian.h>
#if __BYTE_ORDER == __LITTLE_ENDIAN
#include <byteswap.h>
#define CSR1212_BE16_TO_CPU(quad)	bswap_16(quad)
#define CSR1212_CPU_TO_BE16(quad)	bswap_16(quad)
#define CSR1212_BE32_TO_CPU(quad)	bswap_32(quad)
#define CSR1212_CPU_TO_BE32(quad)	bswap_32(quad)
#define CSR1212_BE64_TO_CPU(quad)	bswap_64(quad)
#define CSR1212_CPU_TO_BE64(quad)	bswap_64(quad)
#else
#define CSR1212_BE16_TO_CPU(quad)	(quad)
#define CSR1212_CPU_TO_BE16(quad)	(quad)
#define CSR1212_BE32_TO_CPU(quad)	(quad)
#define CSR1212_CPU_TO_BE32(quad)	(quad)
#define CSR1212_BE64_TO_CPU(quad)	(quad)
#define CSR1212_CPU_TO_BE64(quad)	(quad)
#endif

#include <errno.h>
#define CSR1212_SUCCESS (0)
#define CSR1212_EINVAL	(EINVAL)
#define CSR1212_ENOMEM	(ENOMEM)
#define CSR1212_ENOENT	(ENOENT)
#define CSR1212_EIO	(EIO)
#define CSR1212_EBUSY	(EBUSY)

#endif


#define CSR1212_KV_VAL_MASK			0xffffff
#define CSR1212_KV_KEY_SHIFT			24
#define CSR1212_KV_KEY_TYPE_SHIFT		6
#define CSR1212_KV_KEY_ID_MASK			0x3f
#define CSR1212_KV_KEY_TYPE_MASK		0x3		/* After shift */


/* CSR 1212 key types */
#define CSR1212_KV_TYPE_IMMEDIATE		0
#define CSR1212_KV_TYPE_CSR_OFFSET		1
#define CSR1212_KV_TYPE_LEAF			2
#define CSR1212_KV_TYPE_DIRECTORY		3


/* CSR 1212 key ids */
#define CSR1212_KV_ID_DESCRIPTOR		0x01
#define CSR1212_KV_ID_BUS_DEPENDENT_INFO	0x02
#define CSR1212_KV_ID_VENDOR			0x03
#define CSR1212_KV_ID_HARDWARE_VERSION		0x04
#define CSR1212_KV_ID_MODULE			0x07
#define CSR1212_KV_ID_NODE_CAPABILITIES		0x0C
#define CSR1212_KV_ID_EUI_64			0x0D
#define CSR1212_KV_ID_UNIT			0x11
#define CSR1212_KV_ID_SPECIFIER_ID		0x12
#define CSR1212_KV_ID_VERSION			0x13
#define CSR1212_KV_ID_DEPENDENT_INFO		0x14
#define CSR1212_KV_ID_UNIT_LOCATION		0x15
#define CSR1212_KV_ID_MODEL			0x17
#define CSR1212_KV_ID_INSTANCE			0x18
#define CSR1212_KV_ID_KEYWORD			0x19
#define CSR1212_KV_ID_FEATURE			0x1A
#define CSR1212_KV_ID_EXTENDED_ROM		0x1B
#define CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID	0x1C
#define CSR1212_KV_ID_EXTENDED_KEY		0x1D
#define CSR1212_KV_ID_EXTENDED_DATA		0x1E
#define CSR1212_KV_ID_MODIFIABLE_DESCRIPTOR	0x1F
#define CSR1212_KV_ID_DIRECTORY_ID		0x20
#define CSR1212_KV_ID_REVISION			0x21


/* IEEE 1212 Address space map */
#define CSR1212_ALL_SPACE_BASE			(0x000000000000ULL)
#define CSR1212_ALL_SPACE_SIZE			(1ULL << 48)
#define CSR1212_ALL_SPACE_END			(CSR1212_ALL_SPACE_BASE + CSR1212_ALL_SPACE_SIZE)

#define  CSR1212_MEMORY_SPACE_BASE		(0x000000000000ULL)
#define  CSR1212_MEMORY_SPACE_SIZE		((256ULL * (1ULL << 40)) - (512ULL * (1ULL << 20)))
#define  CSR1212_MEMORY_SPACE_END		(CSR1212_MEMORY_SPACE_BASE + CSR1212_MEMORY_SPACE_SIZE)

#define  CSR1212_PRIVATE_SPACE_BASE		(0xffffe0000000ULL)
#define  CSR1212_PRIVATE_SPACE_SIZE		(256ULL * (1ULL << 20))
#define  CSR1212_PRIVATE_SPACE_END		(CSR1212_PRIVATE_SPACE_BASE + CSR1212_PRIVATE_SPACE_SIZE)

#define  CSR1212_REGISTER_SPACE_BASE		(0xfffff0000000ULL)
#define  CSR1212_REGISTER_SPACE_SIZE		(256ULL * (1ULL << 20))
#define  CSR1212_REGISTER_SPACE_END		(CSR1212_REGISTER_SPACE_BASE + CSR1212_REGISTER_SPACE_SIZE)

#define  CSR1212_CSR_ARCH_REG_SPACE_BASE	(0xfffff0000000ULL)
#define  CSR1212_CSR_ARCH_REG_SPACE_SIZE	(512)
#define  CSR1212_CSR_ARCH_REG_SPACE_END		(CSR1212_CSR_ARCH_REG_SPACE_BASE + CSR1212_CSR_ARCH_REG_SPACE_SIZE)
#define  CSR1212_CSR_ARCH_REG_SPACE_OFFSET	(CSR1212_CSR_ARCH_REG_SPACE_BASE - CSR1212_REGISTER_SPACE_BASE)

#define  CSR1212_CSR_BUS_DEP_REG_SPACE_BASE	(0xfffff0000200ULL)
#define  CSR1212_CSR_BUS_DEP_REG_SPACE_SIZE	(512)
#define  CSR1212_CSR_BUS_DEP_REG_SPACE_END	(CSR1212_CSR_BUS_DEP_REG_SPACE_BASE + CSR1212_CSR_BUS_DEP_REG_SPACE_SIZE)
#define  CSR1212_CSR_BUS_DEP_REG_SPACE_OFFSET	(CSR1212_CSR_BUS_DEP_REG_SPACE_BASE - CSR1212_REGISTER_SPACE_BASE)

#define  CSR1212_CONFIG_ROM_SPACE_BASE		(0xfffff0000400ULL)
#define  CSR1212_CONFIG_ROM_SPACE_SIZE		(1024)
#define  CSR1212_CONFIG_ROM_SPACE_END		(CSR1212_CONFIG_ROM_SPACE_BASE + CSR1212_CONFIG_ROM_SPACE_SIZE)
#define  CSR1212_CONFIG_ROM_SPACE_OFFSET	(CSR1212_CONFIG_ROM_SPACE_BASE - CSR1212_REGISTER_SPACE_BASE)

#define  CSR1212_EXTENED_ROM_SIZE		(0x10000 * sizeof(u_int32_t))

#define  CSR1212_UNITS_SPACE_BASE		(0xfffff0000800ULL)
#define  CSR1212_UNITS_SPACE_SIZE		((256ULL * (1ULL << 20)) - 2048)
#define  CSR1212_UNITS_SPACE_END		(CSR1212_UNITS_SPACE_BASE + CSR1212_UNITS_SPACE_SIZE)
#define  CSR1212_UNITS_SPACE_OFFSET		(CSR1212_UNITS_SPACE_BASE - CSR1212_REGISTER_SPACE_BASE)




/* Config ROM image structures */
struct csr1212_bus_info_block_img {
	u_int8_t length;
	u_int8_t crc_length;
	u_int16_t crc;
	u_int32_t data[0];
};

#define CSR1212_KV_KEY(quad)		(CSR1212_BE32_TO_CPU(quad) >> CSR1212_KV_KEY_SHIFT)
#define CSR1212_KV_KEY_TYPE(quad)	(CSR1212_KV_KEY(quad) >> CSR1212_KV_KEY_TYPE_SHIFT)
#define CSR1212_KV_KEY_ID(quad)		(CSR1212_KV_KEY(quad) & CSR1212_KV_KEY_ID_MASK)
#define CSR1212_KV_VAL(quad)		(CSR1212_BE32_TO_CPU(quad) & CSR1212_KV_VAL_MASK)

#define CSR1212_SET_KV_KEY(quad, key)	((quad) = \
	CSR1212_CPU_TO_BE32(CSR1212_KV_VAL(quad) | ((key) << CSR1212_KV_KEY_SHIFT)))
#define CSR1212_SET_KV_VAL(quad, val)	((quad) = \
	CSR1212_CPU_TO_BE32((CSR1212_KV_KEY(quad) << CSR1212_KV_KEY_SHIFT) | (val)))
#define CSR1212_SET_KV_TYPEID(quad, type, id)	((quad) = \
	CSR1212_CPU_TO_BE32(CSR1212_KV_VAL(quad) | \
	(((((type) & CSR1212_KV_KEY_TYPE_MASK) << CSR1212_KV_KEY_TYPE_SHIFT) | \
	  ((id) & CSR1212_KV_KEY_ID_MASK)) << CSR1212_KV_KEY_SHIFT)))

typedef u_int32_t csr1212_quad_t;


struct csr1212_keyval_img {
	u_int16_t length;
	u_int16_t crc;
	csr1212_quad_t data[0];
};

struct csr1212_leaf {
	int len;
	u_int32_t *data;
};

struct csr1212_dentry {
	struct csr1212_dentry *next, *prev;
	struct csr1212_keyval *kv;
};

struct csr1212_directory {
	int len;
	struct csr1212_dentry *dentries_head, *dentries_tail;
};

struct csr1212_keyval {
	struct {
		u_int8_t type;
		u_int8_t id;
	} key;
	union {
		u_int32_t immediate;
		u_int32_t csr_offset;
		struct csr1212_leaf leaf;
		struct csr1212_directory directory;
	} value;
	struct csr1212_keyval *associate;
	int refcnt;

	/* used in generating and/or parsing CSR image */
	struct csr1212_keyval *next, *prev;	/* flat list of CSR elements */
	u_int32_t offset;	/* position in CSR from 0xffff f000 0000 */
	u_int8_t valid;		/* flag indicating keyval has valid data*/
};


struct csr1212_cache_region {
	struct csr1212_cache_region *next, *prev;
	u_int32_t offset_start;		/* inclusive */
	u_int32_t offset_end;		/* exclusive */
};

struct csr1212_csr_rom_cache {
	struct csr1212_csr_rom_cache *next, *prev;
	struct csr1212_cache_region *filled_head, *filled_tail;
	struct csr1212_keyval *layout_head, *layout_tail;
	size_t size;
	u_int32_t offset;
	struct csr1212_keyval *ext_rom;
	size_t len;

	/* Must be last */
	u_int32_t data[0];
};

struct csr1212_csr {
	size_t bus_info_len;	/* bus info block length in quadlets */
	u_int32_t *bus_info_data;	/* bus info data incl bus name and EUI */

	void *private;		/* private, bus specific data */
	struct csr1212_bus_ops *ops;

	struct csr1212_keyval *root_kv;

	u_int8_t local_csr;	/* flag indicating local or remote ConfigROM */
	int max_rom;		/* max bytes readable in Config ROM region */

	/* Items below used for image parsing and generation */
	struct csr1212_csr_rom_cache *cache_head, *cache_tail;
};

struct csr1212_bus_ops {
	/* This function is used by csr1212 to read additional information
	 * from remote nodes when parsing a Config ROM (i.e., read Config ROM
	 * entries located in the Units Space.  Must return 0 on success
	 * anything else indicates an error. */
	int (*bus_read) (struct csr1212_csr *csr, u_int64_t addr,
			 u_int16_t length, void *buffer);

	/* This function is used by csr1212 to allocate a region in units space
	 * in the event that Config ROM entries don't all fit in the predefined
	 * 1K region. */
	u_int64_t (*allocate_addr_range) (u_int64_t size, u_int32_t alignment);


	/* This function is used by csr1212 to release a region in units space
	 * that is no longer needed. */
	void (*release_addr) (u_int64_t addr);

	/* This function is used by csr1212 to determine the max read request
	 * supported by a remote node when reading the ConfigROM space.  Must
	 * return 0, 1, or 2 per IEEE 1212.  */
	int (*get_max_rom) (u_int32_t *bus_info);
};




/* Descriptor Leaf manipulation macros */
#define CSR1212_DESCRIPTOR_LEAF_TYPE_SHIFT 24
#define CSR1212_DESCRIPTOR_LEAF_SPECIFIER_ID_MASK 0xffffff
#define CSR1212_DESCRIPTOR_LEAF_OVERHEAD (1 * sizeof(u_int32_t))

#define CSR1212_DESCRIPTOR_LEAF_TYPE(leaf) \
	(CSR1212_BE32_TO_CPU((leaf)->data[0]) >> CSR1212_DESCRIPTOR_LEAF_TYPE_SHIFT)
#define CSR1212_DESCRIPTOR_LEAF_SPECIFIER_ID(leaf) \
	(CSR1212_BE32_TO_CPU((leaf)->data[0]) & \
	 CSR1212_DESCRIPTOR_LEAF_SPECIFIER_ID_MASK)
#define CSR1212_DESCRIPTOR_LEAF_DATA(leaf) \
	(&((leaf)->data[1]))

#define CSR1212_DESCRIPTOR_LEAF_SET_TYPE(leaf, type) \
	((leaf)->data[0] = \
	 CSR1212_CPU_TO_BE32(CSR1212_DESCRIPTOR_LEAF_SPECIFIER_ID(leaf) | \
			     ((type) << CSR1212_DESCRIPTOR_LEAF_TYPE_SHIFT)))
#define CSR1212_DESCRIPTOR_LEAF_SET_SPECIFIER_ID(leaf, spec_id) \
	((leaf)->data[0] = \
	 CSR1212_CPU_TO_BE32((CSR1212_DESCRIPTOR_LEAF_TYPE(leaf) << \
			      CSR1212_DESCRIPTOR_LEAF_TYPE_SHIFT) | \
			     ((spec_id) & CSR1212_DESCRIPTOR_LEAF_SPECIFIER_ID_MASK)))

/* Text Descriptor Leaf manipulation macros */
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_WIDTH_SHIFT 28
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_WIDTH_MASK 0xf /* after shift */
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_CHAR_SET_SHIFT 16
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_CHAR_SET_MASK 0xfff  /* after shift */
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_LANGUAGE_MASK 0xffff
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_OVERHEAD (1 * sizeof(u_int32_t))

#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_WIDTH(leaf) \
	(CSR1212_BE32_TO_CPU((leaf)->data[1]) >> \
	 CSR1212_TEXTUAL_DESCRIPTOR_LEAF_WIDTH_SHIFT)
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_CHAR_SET(leaf) \
	((CSR1212_BE32_TO_CPU((leaf)->data[1]) >> \
			     CSR1212_TEXTUAL_DESCRIPTOR_LEAF_CHAR_SET_SHIFT) & \
			    CSR1212_TEXTUAL_DESCRIPTOR_LEAF_CHAR_SET_MASK)
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_LANGUAGE(leaf) \
	(CSR1212_BE32_TO_CPU((leaf)->data[1]) & \
	 CSR1212_TEXTUAL_DESCRIPTOR_LEAF_LANGUAGE_MASK)
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_DATA(leaf) \
	(&((leaf)->data[2]))

#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_SET_WIDTH(leaf, width) \
	((leaf)->data[2] = \
	 ((leaf)->data[2] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_TEXTUAL_DESCRIPTOR_LEAF_WIDTH_MASK << \
				CSR1212_TEXTUAL_DESCRIPTOR_LEAF_WIDTH_SHIFT))) | \
	 CSR1212_CPU_TO_BE32(((width) & \
			      CSR1212_TEXTUAL_DESCRIPTOR_LEAF_WIDTH_MASK) << \
			     CSR1212_TEXTUAL_DESCRIPTOR_LEAF_WIDTH_SHIFT))
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_SET_CHAR_SET(leaf, char_set) \
	((leaf)->data[2] = \
	 ((leaf)->data[2] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_TEXTUAL_DESCRIPTOR_LEAF_CHAR_SET_MASK << \
				CSR1212_TEXTUAL_DESCRIPTOR_LEAF_CHAR_SET_SHIFT))) | \
	 CSR1212_CPU_TO_BE32(((char_set) & \
			      CSR1212_TEXTUAL_DESCRIPTOR_LEAF_CHAR_SET_MASK) << \
			     CSR1212_TEXTUAL_DESCRIPTOR_LEAF_CHAR_SET_SHIFT))
#define CSR1212_TEXTUAL_DESCRIPTOR_LEAF_SET_LANGUAGE(leaf, language) \
	((leaf)->data[2] = \
	 ((leaf)->data[2] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_TEXTUAL_DESCRIPTOR_LEAF_LANGUAGE_MASK))) | \
	 CSR1212_CPU_TO_BE32(((language) & \
			      CSR1212_TEXTUAL_DESCRIPTOR_LEAF_LANGUAGE_MASK)))


/* Icon Descriptor Leaf manipulation macros */
#define CSR1212_ICON_DESCRIPTOR_LEAF_VERSION_MASK 0xffffff
#define CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE_DEPTH_SHIFT 30
#define CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE_DEPTH_MASK 0x3 /* after shift */
#define CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE_SHIFT 16
#define CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE_MASK 0xf /* after shift */
#define CSR1212_ICON_DESCRIPTOR_LEAF_LANGUAGE_MASK 0xffff
#define CSR1212_ICON_DESCRIPTOR_LEAF_HSCAN_SHIFT 16
#define CSR1212_ICON_DESCRIPTOR_LEAF_HSCAN_MASK 0xffff /* after shift */
#define CSR1212_ICON_DESCRIPTOR_LEAF_VSCAN_MASK 0xffff
#define CSR1212_ICON_DESCRIPTOR_LEAF_OVERHEAD (3 * sizeof(u_int32_t))

#define CSR1212_ICON_DESCRIPTOR_LEAF_VERSION(leaf) \
	(CSR1212_BE32_TO_CPU((leaf)->data[2]) & \
	 CSR1212_ICON_DESCRIPTOR_LEAF_VERSION_MASK)

#define CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE_DEPTH(leaf) \
	(CSR1212_BE32_TO_CPU((leaf)->data[3]) >> \
	 CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE_DEPTH_SHIFT)

#define CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE(leaf) \
	((CSR1212_BE32_TO_CPU((leaf)->data[3]) >> \
	  CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE_SHIFT) & \
	 CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE_MASK)

#define CSR1212_ICON_DESCRIPTOR_LEAF_LANGUAGE(leaf) \
	(CSR1212_BE32_TO_CPU((leaf)->data[3]) & \
	 CSR1212_ICON_DESCRIPTOR_LEAF_LANGUAGE_MASK)

#define CSR1212_ICON_DESCRIPTOR_LEAF_HSCAN(leaf) \
	((CSR1212_BE32_TO_CPU((leaf)->data[4]) >> \
	  CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_HSCAN_SHIFT) & \
	 CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_HSCAN_MASK)

#define CSR1212_ICON_DESCRIPTOR_LEAF_VSCAN(leaf) \
	(CSR1212_BE32_TO_CPU((leaf)->data[4]) & \
	 CSR1212_ICON_DESCRIPTOR_LEAF_VSCAN_MASK)

#define CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE(leaf) \
	(&((leaf)->data[5]))

static inline u_int32_t *CSR1212_ICON_DESCRIPTOR_LEAF_PIXELS(struct csr1212_leaf *leaf)
{
	static const int pd[4] = { 0, 4, 16, 256 };
	static const int cs[16] = { 4, 2 };
	int ps = pd[CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE_DEPTH(leaf)];
	
	return &leaf->data[5 +
			  (ps * cs[CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE(leaf)]) /
			   sizeof(u_int32_t)];
}

#define CSR1212_ICON_DESCRIPTOR_LEAF_SET_VERSION(leaf, version) \
	((leaf)->data[2] = \
	 ((leaf)->data[2] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_ICON_DESCRIPTOR_LEAF_VERSION_MASK))) | \
	 CSR1212_CPU_TO_BE32(((version) & \
			      CSR1212_ICON_DESCRIPTOR_LEAF_VERSION_MASK)))

#define CSR1212_ICON_DESCRIPTOR_LEAF_SET_PALETTE_DEPTH(leaf, palette_depth) \
	((leaf)->data[3] = \
	 ((leaf)->data[3] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE_DEPTH_MASK << \
				CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE_DEPTH_SHIFT))) | \
	 CSR1212_CPU_TO_BE32(((palette_depth) & \
			      CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE_DEPTH_MASK) << \
			     CSR1212_ICON_DESCRIPTOR_LEAF_PALETTE_DEPTH_SHIFT))

#define CSR1212_ICON_DESCRIPTOR_LEAF_SET_COLOR_SPACE(leaf, color_space) \
	((leaf)->data[3] = \
	 ((leaf)->data[3] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE_MASK << \
				CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE_SHIFT))) | \
	 CSR1212_CPU_TO_BE32(((color_space) & \
			      CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE_MASK) << \
			     CSR1212_ICON_DESCRIPTOR_LEAF_COLOR_SPACE_SHIFT))

#define CSR1212_ICON_DESCRIPTOR_LEAF_SET_LANGUAGE(leaf, language) \
	((leaf)->data[3] = \
	 ((leaf)->data[3] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_ICON_DESCRIPTOR_LEAF_LANGUAGE_MASK))) | \
	 CSR1212_CPU_TO_BE32(((language) & \
			      CSR1212_ICON_DESCRIPTOR_LEAF_LANGUAGE_MASK)))

#define CSR1212_ICON_DESCRIPTOR_LEAF_SET_HSCAN(leaf, hscan) \
	((leaf)->data[4] = \
	 ((leaf)->data[4] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_ICON_DESCRIPTOR_LEAF_HSCAN_MASK << \
				CSR1212_ICON_DESCRIPTOR_LEAF_HSCAN_SHIFT))) | \
	 CSR1212_CPU_TO_BE32(((hscan) & \
			      CSR1212_ICON_DESCRIPTOR_LEAF_HSCAN_MASK) << \
			     CSR1212_ICON_DESCRIPTOR_LEAF_HSCAN_SHIFT))

#define CSR1212_ICON_DESCRIPTOR_LEAF_SET_VSCAN(leaf, vscan) \
	((leaf)->data[4] = \
	 (((leaf)->data[4] & \
	  CSR1212_CPU_TO_BE32(~CSR1212_ICON_DESCRIPTOR_LEAF_VSCAN_MASK))) | \
	 CSR1212_CPU_TO_BE32(((vscan) & \
			      CSR1212_ICON_DESCRIPTOR_LEAF_VSCAN_MASK)))


/* Modifiable Descriptor Leaf manipulation macros */
#define CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_MAX_SIZE_SHIFT 16
#define CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_MAX_SIZE_MASK 0xffff
#define CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_ADDR_HI_SHIFT 32
#define CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_ADDR_HI_MASK 0xffff
#define CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_ADDR_LO_MASK 0xffffffffULL

#define CSR1212_MODIFIABLE_DESCRIPTOR_MAX_SIZE(leaf) \
	CSR1212_BE16_TO_CPU((leaf)->data[0] >> CSR1212_MODIFIABLE_DESCRIPTOR_MAX_SIZE_SHIFT)

#define CSR1212_MODIFIABLE_DESCRIPTOR_ADDRESS(leaf) \
	(CSR1212_BE16_TO_CPU(((u_int64_t)((leaf)->data[0])) << \
			     CSR1212_MODIFIABLE_DESCRIPTOR_ADDR_HI_SHIFT) | \
	 CSR1212_BE32_TO_CPU((leaf)->data[1]))

#define CSR1212_MODIFIABLE_DESCRIPTOR_SET_MAX_SIZE(leaf, size) \
	((leaf)->data[0] = \
	 ((leaf)->data[0] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_MAX_SIZE_MASK << \
				CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_MAX_SIZE_SHIFT))) | \
	 CSR1212_CPU_TO_BE32(((size) & \
			      CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_MAX_SIZE_MASK) << \
			     CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_MAX_SIZE_SHIFT))

#define CSR1212_MODIFIABLE_DESCRIPTOR_SET_ADDRESS_HI(leaf, addr) \
	((leaf)->data[0] = \
	 ((leaf)->data[0] & \
	  CSR1212_CPU_TO_BE32(~(CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_ADDR_HI_MASK))) | \
	  CSR1212_CPU_TO_BE32(((addr) & \
			       CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_ADDR_HI_MASK)))

#define CSR1212_MODIFIABLE_DESCRIPTOR_SET_ADDRESS_LO(leaf, addr) \
	((leaf)->data[1] = \
	 CSR1212_CPU_TO_BE32(addr & CSR1212_MODIFIABLE_DESCRIPTOR_LEAF_ADDR_LO_MASK))



extern u_int16_t csr1212_crc16(const u_int32_t *buffer, size_t length);
extern struct csr1212_csr *csr1212_create_csr(struct csr1212_bus_ops *ops,
					      size_t bus_info_size,
					      void *private);
extern void csr1212_init_local_csr(struct csr1212_csr *csr,
				   const u_int32_t *bus_info_data, int max_rom);
extern struct csr1212_keyval *csr1212_new_immediate(u_int8_t key, u_int32_t value);
extern struct csr1212_keyval *csr1212_new_leaf(u_int8_t key, const void *data, size_t data_len);
extern struct csr1212_keyval *csr1212_new_csr_offset(u_int8_t key, u_int32_t csr_offset);
extern struct csr1212_keyval *csr1212_new_directory(u_int8_t key);
extern int csr1212_associate_keyval(struct csr1212_keyval *kv,
				    struct csr1212_keyval *associate);
extern int csr1212_attach_keyval_to_directory(struct csr1212_keyval *dir,
					      struct csr1212_keyval *kv);
extern struct csr1212_keyval *csr1212_new_extended_immediate(u_int32_t spec, u_int32_t key,
							     u_int32_t value);
extern struct csr1212_keyval *csr1212_new_extended_leaf(u_int32_t spec, u_int32_t key,
							const void *data, size_t data_len);
extern struct csr1212_keyval *csr1212_new_descriptor_leaf(u_int8_t dtype,
							  u_int32_t specifier_id,
							  const void *data,
							  size_t data_len);
extern struct csr1212_keyval *csr1212_new_textual_descriptor_leaf(u_int8_t cwidth,
								  u_int16_t cset,
								  u_int16_t language,
								  const void *data,
								  size_t data_len);
extern struct csr1212_keyval *csr1212_new_string_descriptor_leaf(const char *s);
extern struct csr1212_keyval *csr1212_new_icon_descriptor_leaf(u_int32_t version,
							       u_int8_t palette_depth,
							       u_int8_t color_space,
							       u_int16_t language,
							       u_int16_t hscan,
							       u_int16_t vscan,
							       u_int32_t *palette,
							       u_int32_t *pixels);
extern struct csr1212_keyval *csr1212_new_modifiable_descriptor_leaf(u_int16_t max_size,
								     u_int64_t address);
extern struct csr1212_keyval *csr1212_new_keyword_leaf(int strc, const char *strv[]);
extern int csr1212_detach_keyval_from_directory(struct csr1212_keyval *dir,
						struct csr1212_keyval *kv);
extern void csr1212_disassociate_keyval(struct csr1212_keyval *kv);
extern int csr1212_destroy_keyval(struct csr1212_keyval *kv);
extern void csr1212_destroy_csr(struct csr1212_csr *csr);

extern int csr1212_read(struct csr1212_csr *csr, u_int32_t offset, void *buffer,
	u_int32_t len);
extern int csr1212_generate_csr_image(struct csr1212_csr *csr);

extern int _csr1212_read_keyval(struct csr1212_csr *csr, struct csr1212_keyval *kv);
extern int csr1212_parse_csr(struct csr1212_csr *csr, size_t bus_info_len);




static inline struct csr1212_csr_rom_cache *csr1212_rom_cache_malloc(u_int32_t offset,
								     u_int32_t size)
{
	struct csr1212_csr_rom_cache *cache;

	cache = CSR1212_MALLOC(sizeof(struct csr1212_csr_rom_cache) + size);

	if (!cache)
		return NULL;

	cache->next = NULL;
	cache->prev = NULL;
	cache->filled_head = NULL;
	cache->filled_tail = NULL;
	cache->layout_head = NULL;
	cache->layout_tail = NULL;
	cache->offset = offset;
	cache->size = size;
	cache->ext_rom = NULL;

	return cache;
}


static inline struct csr1212_keyval *csr1212_get_keyval(struct csr1212_csr *csr,
							struct csr1212_keyval *kv)
{
	if (!kv->valid)
		if (_csr1212_read_keyval(csr, kv))
			return NULL;
	return kv;

}

/*
 * This macro allows for looping over the keyval entries in a directory and it
 * ensures that keyvals from remote ConfigROMs are parsed proper.
 *
 * csr is a struct csr1212_csr * that points to CSR associated with dir.
 * kv is a struct csr1212_keyval * that'll point to the current keyval.
 * dir is a struct csr1212_keyval * that points to the directory to be looped.
 * pos is a struct csr1212_dentry * that is used internally for indexing.
 * 
 * kv will be NULL upon exit of the loop in the event of an error or point
 * to last keyval if the loop completes naturally.
 */
#define csr1212_for_each_dir_entry(csr, kv, dir, pos)				\
	if ((kv = NULL) || csr1212_get_keyval((csr), (dir)))			\
		for (pos = (dir)->value.directory.dentries_head;		\
		     pos && (kv = csr1212_get_keyval((csr), pos->kv));		\
		     pos = pos->next)



#endif /* __CSR1212_H__ */

--Boundary-00=_61SC/vUfYwJDyiD--




