From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: Dynamic ConfigROM Support
References: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net> <200306031407.31908.fgretief@sun.ac.za> <1054656328.5718.333.camel@stevek>
In-Reply-To: <1054656328.5718.333.camel@stevek>
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_JWZ3+Kgzb5/jf7m"
Message-Id: <200306040845.29547.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  3 23:46:08 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kinnebergsteve@acmsystems.com
Cc: linux1394-devel@lists.sourceforge.net

--Boundary-00=_JWZ3+Kgzb5/jf7m
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Steve,

On Tuesday 03 June 2003 18:05, you wrote:
>
> If you want to contribute, feel free to post a patch to this list.
>

The attached files are a proof of concept for ConfigROM management. 
It has not been integrated into linux1394 yet. Will do that shortly.  
I would really like some comments about the code and what features 
could be added.

Cheers
  Francois Retief

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University

--Boundary-00=_JWZ3+Kgzb5/jf7m
Content-Type: text/x-csrc;
  charset="utf-8";
  name="cfrom.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="cfrom.c"

/*
 * Dynamic ConfigROM creation and management support.
 *
 * Copyright (C) 2003  Francois Retief <fgretief@sun.ac.za>
 *
 * This code is licensed under the GPL.  See the file COPYING in the root
 * directory of the kernel sources for details.
 */

/* Overview:  These routines implements the ConfigROM in a tree structure.
 *    New entries (and directories) can be added and others removed. When
 *    all changes are finalized, the cfrom_generate(..) function can be
 *    called to create a ConfigROM image for IEEE 1394 bus.
 */
 
/* Warning: This is still proof of concept code. */

#include <stdlib.h>
#include <stdio.h>
#include <stdint.h>

//#include <linux/list.h>
#include "list.h"

#include "cfrom.h"

/* ************************************************************************* */

int cfrom_init_rom(cfrom_t *rom)
{
	cfrom_dir_t *root;

	if (!rom)
		return -1;

	rom->version = 2;

	// Fill businfo block with dummy data
	rom->bus_info_blk[0] = 0x31333934; // '1394'
	rom->bus_info_blk[1] = 0x00000000;
	rom->bus_info_blk[2] = 0x00000000;
	rom->bus_info_blk[3] = 0x00000000;
	// XXX: replace with correct data from HPSB system

	// Initialise root tree entry
	root = &rom->rootdir;
	INIT_LIST_HEAD(&root->list);
	INIT_LIST_HEAD(&root->u.directory);
	root->type = CR_TYPE_DIRECTORY;
	root->key = -1;
	root->length = 0;
	root->parent = NULL;

	return 0;
}

/* ************************************************************************* */

int cfrom_aquire_key(cfrom_t *rom)
{
	if (!rom)
		return -1;

	// XXX: lock rom for exclusive use
	return 0;
}
int cfrom_release_key(cfrom_t *rom)
{
	if (!rom)
		return -1;

	// XXX: release rom lock
	return 0;
}

/* ************************************************************************* */

int cfrom_get_rootdir(cfrom_t *rom, cfrom_dir_t **rootdir)
{
	if (!rom || !rootdir)
		return -1;
	*rootdir = &rom->rootdir;
	return 0;
}

/* ************************************************************************* */

cfrom_entry_t *cfrom_new_entry(int extra)
{
	cfrom_entry_t *entry;

	if (extra < 0)
		extra = 0;
	else if ((extra % sizeof(uint32_t)) != 0)
		extra += sizeof(uint32_t) - (extra % sizeof(uint32_t));

	entry = malloc(sizeof(cfrom_entry_t) + extra);
	if (entry) {
		// Initialize entry structure
		INIT_LIST_HEAD(&entry->list);
	}
	return entry;
}

/* ************************************************************************* */

int cfrom_create_directory(cfrom_dir_t **newdir)
{
	if (!newdir)
		return -1;

	*newdir = malloc(sizeof(cfrom_dir_t));
	if (*newdir == NULL)
		return -2;

	(*newdir)->type = CR_TYPE_DIRECTORY;
	INIT_LIST_HEAD(&(*newdir)->u.directory);
	(*newdir)->length = 0;
	(*newdir)->parent = NULL;
	// XXX: What else do we need to initialize?
	return 0;
}

/* ************************************************************************* */

static int cfrom_find_entry(cfrom_dir_t *dir, int type, int key, cfrom_entry_t **entry)
{
	struct list_head *pos;

	list_for_each(pos, &dir->u.directory) {
		*entry = list_entry(pos, cfrom_entry_t, list);

		if ( ((type == -1) || (type == (*entry)->type)) &&
		     ((key == -1) || (key == (*entry)->key)) )
			return 1; // found entry
	}
	*entry = NULL;
	return 0; // found nothing
}

/* ************************************************************************* */

static int cfrom_add_entry(cfrom_dir_t *dir, int type, int key, cfrom_entry_t *entry)
{
	INIT_LIST_HEAD(&entry->list);
	entry->type = type;
	entry->key = key;
	if ((entry->length % 4) != 0) // Make sure length is a multiple of 4
		 entry->length += 4 - entry->length % 4;

	entry->parent = dir;
	list_add_tail(&entry->list, &dir->u.directory);
	dir->length += 4;
	return 0;
}

/* ************************************************************************* */

static int cfrom_add_entry_after(cfrom_entry_t *here, int type, int key, cfrom_entry_t *entry)
{
	INIT_LIST_HEAD(&entry->list);
	entry->type = type;
	entry->key = key;
	if ((entry->length % 4) != 0) // Make sure length is a multiple of 4
		 entry->length += 4 - entry->length % 4;

	entry->parent = here->parent;
	list_add(&entry->list, &here->list);
	here->parent->length += 4;    // Update length field in the parent directory
	return 0;
}

/* ************************************************************************* */

static int cfrom_add_entry_descriptor(cfrom_dir_t *dir, int key, cfrom_entry_t *entry)
{
	int ret;
	cfrom_entry_t *des;

	INIT_LIST_HEAD(&entry->list);
	entry->type = CR_TYPE_LEAF;
	entry->key = CR_KEY_DESCRIPTOR;
	if ((entry->length % 4) != 0) // Make sure length is a multiple of 4
		 entry->length += 4 - entry->length % 4;

	/* Descriptor (restrictions):
	 * - descriptor leaf entry may appear in any directory
	 * - describe dir-entry immediately preceding   (i.e. key)
	 *   + except for a descriptor directory
	 * - descriptor leaf entry shall not be the first entry in a directory
	 *   + except for a descriptor directory
	 * - descriptor leaf entry shall not follow a another descriptor entry or directory entry.
	 *
	 * [if (key == -1), then insert without checking descriptor restrictions]
	 */

	if ((key == -1) || (dir->key == CR_KEY_DESCRIPTOR)) {
		// Add descriptor to back of the directory
		entry->parent = dir;
		list_add_tail(&entry->list, &dir->u.directory);
		dir->length += 4;
	    return 0;
	}
 
	// find the associated key's entry in the directory
	ret = cfrom_find_entry(dir, -1, key, &des);
	if ((ret <= 0) || (des == NULL))
		goto fail; // no key found


	// XXX: more checks need to be done


	// Add descriptor after associated key's entry.
	entry->parent = des->parent;
	list_add(&entry->list, &des->list);
	des->parent->length += 4; // Update length field in the parent directory
	return 0;

    /* No key found, unable to insert the descriptor, dispose of entry */
fail:
	free(entry);
	return -1;
}

/* ************************************************************************* */

int cfrom_add_immediate(cfrom_dir_t *dir, int key, uint32_t value)
{
	cfrom_entry_t *entry;

	if (!dir)
		return -1;
	if ((key < 0) || (key > 0x3F))
		return -1;

	entry = cfrom_new_entry(0);
	if (entry == NULL)
		return -1;

	entry->u.immediate = value & 0x00FFFFFF;
	entry->length = 4;
	return cfrom_add_entry(dir, CR_TYPE_IMMEDIATE, key, entry);
}

/* ************************************************************************* */

int cfrom_add_CSRoffset(cfrom_dir_t *dir, int key, uint32_t offset)
{
	cfrom_entry_t *entry;

	if (!dir)
		return -1;
	if ((key < 0) || (key > 0x3F))
		return -1;
	if (offset > 0x00FFFFFF)
		printf("WARNING: CSR offset is too large\n");

	entry = cfrom_new_entry(0);
	if (entry == NULL)
		return -1;

	entry->u.CSRoffset = offset & 0x00FFFFFF;
	entry->length = 4;
	return cfrom_add_entry(dir, CR_TYPE_CSROFFSET, key, entry);
}

/* ************************************************************************* */

int cfrom_add_CSRaddress(cfrom_dir_t *dir, int key, uint64_t CSR_addr)
{
	uint32_t offset;

	if (CSR_addr < 0xFFFFF00000000) {
		printf("CSR address must be within the register address space (0xFFFFF0000000 => 0xFFFFFFFFFFFF)\n");
		return -3;
	}
	offset = CSR_addr - 0xFFFFF0000000;
	return cfrom_add_CSRoffset(dir, key, offset);
}

/* ************************************************************************* */

int cfrom_add_leaf(cfrom_dir_t *dir, int key, uint32_t *buffer, size_t buflen)
{
	cfrom_entry_t *entry;

	if (!dir || !buffer)
		return -1;
	if ((key < 0) || (key > 0x3F))
		return -1;
	if (buflen < 0)
		return -1;

	entry = cfrom_new_entry(buflen);
	if (entry == NULL)
		return -1;

	entry->length = buflen;
	entry->u.leaf_buffer = (void *)&entry[1];
	// XXX: leaf must be copied to big-endian format (and padded with zeros)
	memcpy(entry->u.leaf_buffer, buffer, buflen); 
	
	return cfrom_add_entry(dir, CR_TYPE_LEAF, key, entry);
}

/* ************************************************************************* */

int cfrom_add_directory(cfrom_dir_t *dir, int key, cfrom_dir_t *subdir)
{
	if (!dir || !subdir)
		return -1;
	if ((key < 0) || (key > 0x3F))
		return -1;

	return cfrom_add_entry(dir, CR_TYPE_DIRECTORY, key, subdir);
}

/* ************************************************************************* */

int cfrom_add_descriptor(cfrom_dir_t *dir, int key, int descriptor_type, int specifier_id, const unsigned char *buffer, size_t buflen)
{
	int ret;
	cfrom_entry_t *entry;
	cfrom_entry_t *ref, *other;

	if (!dir || !buffer)
		return -1;
	if ((key < -1) || (key > 0x3F))
		return -1;

	/* Construct the rom entry */
	entry = cfrom_new_entry(sizeof(uint32_t) + buflen);
	if (entry == NULL)
		return -1;
                 
	/* Construct a descriptor leaf */
	entry->length = sizeof(uint32_t) + buflen;
	entry->u.leaf_buffer = (uint32_t *)&entry[1];
	entry->u.leaf_buffer[0] = (descriptor_type << 24)|(specifier_id & 0x00FFFFFF);
	// XXX: leaf must be copied to big-endian format (and padded with zeros)
	memcpy(&entry->u.leaf_buffer[1], buffer, buflen);

	// Add descriptor to the directory (taking restriction into account)
	return cfrom_add_entry_descriptor(dir, key, entry);
}

/* ************************************************************************* */

int cfrom_add_string(cfrom_dir_t *dir, int key, const char *min_ascii)
{
	int ret;
	cfrom_entry_t *entry;
	cfrom_entry_t *ref;

	if (!dir || !min_ascii)
		return -1;
	if ((key < -1) || (key > 0x3F))
		return -1;

	entry = cfrom_new_entry(2*sizeof(uint32_t) + strlen(min_ascii));
	if (entry == NULL)
		return -1;

	/* Construct a minimal-ascii string descriptor leaf */
	entry->length = 2*sizeof(uint32_t) + strlen(min_ascii);
	entry->u.leaf_buffer = (void *)&entry[1];
	entry->u.leaf_buffer[0] = 0; // descriptor_type(0) | specifier_id(0);
	entry->u.leaf_buffer[1] = 0; // width(0) | character_set(0) | language(0);

	// XXX: string must be copied to big-endian format (and padded with zeros)
	strcpy((char *)&entry->u.leaf_buffer[2], min_ascii);

	// Add descriptor to the directory (taking restriction into account)
	return cfrom_add_entry_descriptor(dir, key, entry);
}

/* ************************************************************************* */

int cfrom_add_text(cfrom_dir_t *dir, int key, const char *text, int textlen, int char_width, int char_set, int language)
{
	int ret;
	cfrom_entry_t *entry;
	cfrom_entry_t *ref;

	if (!dir || !text)
		return -1;
	if ((key < -1) || (key > 0x3F))
		return -1;

	entry = cfrom_new_entry(2*sizeof(uint32_t) + textlen);
	if (entry == NULL)
		return -1;

	/* Construct a text descriptor leaf */
	entry->length = 2*sizeof(uint32_t) + textlen;
	entry->u.leaf_buffer = (void *)&entry[1];
	entry->u.leaf_buffer[0] = 0; // descriptor_type(0) | specifier_id(0);
	entry->u.leaf_buffer[1] = (char_width<<28)|(char_set<<16)|language;

	// XXX: text must be copied to big-endian format (and padded with zeros)
	memcpy(&entry->u.leaf_buffer[2], text, textlen);

	// Add descriptor to the directory (taking restriction into account)
	return cfrom_add_entry_descriptor(dir, key, entry);
}

/* ************************************************************************* */

int cfrom_add_icon(cfrom_dir_t *dir, int key,
		uint8_t palette_depth,
		uint8_t color_space,
		uint16_t language,
		uint16_t horz_scan,
		uint16_t vert_scan,
		void *palette,
		void *pixels)
{
	/* Warning: this function is untested and contain known bugs. */
#if 0
	const int pd_len[4] = { 0, 4, 16, 256 };
	int ret;
	cfrom_entry_t *ref;
	cfrom_entry_t *entry;
	int palette_len, pixel_len;
	int idx, n;

	if (!dir || !pixels)
		return -1;
	if ((key < -1) || (key > 0x3F))
		return -1;

	palette_depth &= 0x3;
	color_space &= 0xf; // only 0 and 1 is defined
	
	/* Calculate length of palette (in bytes) */
	palette_len = pd_len[palette_depth] * color_space ? sizeof(uint16_t) : sizeof(uint32_t);
	
	/* Calculate length of pixels (in bytes) */
	pixel_len = horz_scan * vert_scan; // pixel count
	if (palette_depth > 0) {
		pixel_len *= (1 << palette_depth) / 8;
	} else {
		pixel_len *= color_space ? sizeof(uint16_t) : sizeof(uint32_t);
	}

	/* Allocate memory for entry */
	entry = cfrom_new_entry(4*sizeof(uint32_t) + palette_len + pixel_len);
	if (entry == NULL)
		return -1;

	/* Construct a icon descriptor leaf */
	entry->length = 4*sizeof(uint32_t) + palette_len + pixel_len;
	entry->u.leaf_buffer = (void *)&entry[1];
	entry->u.leaf_buffer[0] = (1<<24); // descriptor_type(1) | specifier_id(0);
	entry->u.leaf_buffer[1] = 0;       // reserved(0) | version(0);
	entry->u.leaf_buffer[2] = (palette_depth<<30)|(color_space<<24)|(language);
	entry->u.leaf_buffer[3] = (horz_scan<<16)|(vert_scan);
	idx = 4;
	if (palette_len > 0) {
		// XXX: Big fat warning, this is not big-endian compliant, FIXME
		memcpy(&entry->u.leaf_buffer[idx], palette, palette_len);
		idx += palette_len/4;
	)
	// XXX: Big fat warning, this is not big-endian compliant, FIXME
	memcpy(&entry->u.leaf_buffer[idx], pixels, pixel_len);

	// Add descriptor to the directory (taking restriction into account)
	return cfrom_add_entry_descriptor(dir, key, entry);
#else
	return -1;
#endif
}

/* ************************************************************************* */

int cfrom_create_unit_directory(cfrom_dir_t **unitdir, int swSpecID, int swVersion, int swModelID, char *swModelStr)
{
	int ret;

	if (!unitdir)
		return -1;

	ret = cfrom_create_directory(unitdir);
	// XXX: check return value
	ret = cfrom_add_immediate(*unitdir, CR_KEY_SPECIFIER_ID, (swSpecID & 0x00FFFFFF));
	// XXX: check return value
	ret = cfrom_add_immediate(*unitdir, CR_KEY_VERSION, (swVersion & 0x00FFFFFF));
	// XXX: check return value
	ret = cfrom_add_immediate(*unitdir, CR_KEY_MODEL_ID, (swModelID & 0x00FFFFFF));
	// XXX: check return value
	ret = cfrom_add_string(*unitdir, CR_KEY_MODEL_ID, swModelStr);
	// XXX: check return value
	return 0;
}

/* ************************************************************************* */
/* ************************************************************************* */
/* ************************************************************************* */

static int cfrom_del_entry(cfrom_entry_t *entry)
{
	list_del(&entry->list);
	entry->parent->length -= 4;
	free(entry);
	return 0;
}

/* ************************************************************************* */

int cfrom_del_immediate(cfrom_entry_t *entry)
{
	if (!entry) return -1;
	return cfrom_del_entry(entry);
}

/* ************************************************************************* */

int cfrom_del_CSRoffset(cfrom_entry_t *entry)
{
	if (!entry) return -1;
	return cfrom_del_entry(entry);
}

/* ************************************************************************* */

int cfrom_del_leaf(cfrom_entry_t *entry)
{
	if (!entry) return -1;
	return cfrom_del_entry(entry);
}

/* ************************************************************************* */

int cfrom_del_directory(cfrom_dir_t *subdir)
{
	int ret;
	struct list_head *pos;
	struct list_head *tmp;

	if (!subdir)
		return -1;

	list_for_each_safe(pos, tmp, &subdir->u.directory) {
		cfrom_entry_t *entry;
		entry = list_entry(pos, cfrom_entry_t, list);

		switch(entry->type) {

		case CR_TYPE_IMMEDIATE:
		case CR_TYPE_LEAF:
		case CR_TYPE_CSROFFSET:
			ret = cfrom_del_entry(entry);
			break;

		case CR_TYPE_DIRECTORY:
			ret = cfrom_del_directory(entry);
			break;

		default:
			fprintf(stderr, "BUG: Unknown type in tree. [type=%d] Ignoring...\n", entry->type);
			break;
		}
		free(entry);
	}

	return cfrom_del_entry(subdir);
}

/* ************************************************************************* */
/* ************************************************************************* */
/* ************************************************************************* */

int cfrom_search(cfrom_dir_t *dir, int type, int key, cfrom_entry_t **result)
{
	struct list_head *pos;

	if (!dir || !result)
		return -1;
	*result = NULL;

	list_for_each(pos, &dir->u.directory) {
		cfrom_entry_t *entry;
		entry = list_entry(pos, cfrom_entry_t, list);

		if ((entry->type == type) && (entry->key == key)) {
			*result = entry;
			break;
		}
	}

	return 0;
}

/* ************************************************************************* */
/* ************************************************************************* */
/* ************************************************************************* */

static uint16_t cfrom_generate_crc16(uint32_t *ptr, int length)
{
    int shift;
    uint32_t sum, data, crc = 0;
    for (; length > 0; length--) {
        data = *ptr++;
        for (shift = 28; shift >= 0; shift -= 4) {
            sum = ((crc >> 12) ^ (data >> shift)) & 0x000f;
            crc = (crc << 4) ^ (sum << 12) ^ (sum << 5) ^ sum;
        }
        crc &= 0xffff;
    }
    return crc;
}

/* ************************************************************************* */

static int cfrom_generate_leaf(cfrom_entry_t *entry, uint32_t *buffer, int *offset)
{
	int i;
	
	/* Add header: length|CRC */
	buffer[*offset/4] = cfrom_generate_crc16(entry->u.leaf_buffer, entry->length);
	buffer[*offset/4] |= ((entry->length/4)<<16);
	*offset += 4;

	/* Copy leaf data into buffer */
	for (i = 0; i < (entry->length/4); i++) {
		buffer[*offset/4 + i] = entry->u.leaf_buffer[i];
	}

	/* Advance offset pointer */
	*offset += entry->length;
	return *offset;
}

/* ************************************************************************* */

static int cfrom_generate_subdir(cfrom_dir_t *subdir, uint32_t *buffer, int *offset)
{
	struct list_head *pos;
	int dir_start, dir_offset;

	dir_start = *offset;
	buffer[dir_start/4] = ((subdir->length/4)<<16) | 0;//CRC;
	*offset += 4; // length & CRC
	dir_offset = *offset;
	*offset += subdir->length;
	
	list_for_each(pos, &subdir->u.directory) {
		cfrom_entry_t *entry;
		entry = list_entry(pos, cfrom_entry_t, list);

		switch (entry->type) {
			uint32_t value;

		case CR_TYPE_IMMEDIATE:
			value = entry->u.immediate;
			buffer[dir_offset/4] = (((CR_TYPE_IMMEDIATE<<6)|(entry->key&0x3F))<<24)|value;
			dir_offset += 4;
			break;

#define CSR_start 0x400
		case CR_TYPE_CSROFFSET:
			value = entry->u.CSRoffset;
			value -= (CSR_start + *offset);
			value /= 4;
			buffer[dir_offset/4] = (((CR_TYPE_CSROFFSET<<6)|(entry->key&0x3F))<<24)|value;
			dir_offset += 4;
			break;

		case CR_TYPE_LEAF:
			value = *offset - dir_offset;
			value /= 4;
			buffer[dir_offset/4] = (((CR_TYPE_LEAF<<6)|(entry->key&0x3F))<<24)|value;
			dir_offset += 4;

			cfrom_generate_leaf(entry, buffer, offset);
			break;

		case CR_TYPE_DIRECTORY:
			value = *offset - dir_offset;
			value /= 4;
			buffer[dir_offset/4] = (((CR_TYPE_DIRECTORY<<6)|(entry->key&0x3F))<<24)|value;
			dir_offset += 4;

			cfrom_generate_subdir(entry, buffer, offset);
			break;

		default:
			fprintf(stderr, "BUG: Unknown type in tree. [type=%d] Ignoring...\n", entry->type);
			break;
		}
	}

	/* Add CRC value */
	buffer[dir_start/4] |= cfrom_generate_crc16(&buffer[(dir_start+4)/4], subdir->length);
	return *offset;
}

/* ************************************************************************* */

int cfrom_generate(cfrom_t *rom, uint32_t *buffer, size_t *buflen)
{
	if (!rom || !buffer || !buflen)
		return -1;

	// Fill buffer with 0xFFFFFFFF values for easier debugging
	memset(buffer, 0xFF, *buflen);

	// Fill buffer with bus_info block for IEEE 1394 bus.
	buffer[0] = (4<<24) | (4<<16) | cfrom_generate_crc16(rom->bus_info_blk, 4);
	buffer[1] = rom->bus_info_blk[0];
	buffer[2] = rom->bus_info_blk[1];
	buffer[3] = rom->bus_info_blk[2];
	buffer[4] = rom->bus_info_blk[3];
	*buflen = 5 * sizeof(uint32_t);

	// Generate config rom from tree.
	return cfrom_generate_subdir(&rom->rootdir, buffer, buflen);
}

/* ************************************************************************* */
/* ************************************************************************* */
/* ************************************************************************* */

int cfrom_check_minimal_ascii(const char *str)
{
	const char minimal_ascii_table[] = {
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
	while (*str) {
		if (minimal_ascii_table[*str & 0x7F] == 0x00)
			return -1;
		str++;
	}
	return 0; /* string conforms to minimal-ascii, as specified by IEEE 1212 */
}

/* ************************************************************************* */

/* end of file */

--Boundary-00=_JWZ3+Kgzb5/jf7m
Content-Type: text/x-chdr;
  charset="utf-8";
  name="cfrom.h"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="cfrom.h"

/*
 * Dynamic ConfigROM creation and management support.
 *
 * Copyright (C) 2003  Francois Retief <fgretief@sun.ac.za>
 *
 * This code is licensed under the GPL.  See the file COPYING in the root
 * directory of the kernel sources for details.
 */
#ifndef __CFROM_H__
#define __CFROM_H__

/* ************************************************************************* */

typedef struct _cfrom cfrom_t;
typedef struct _cfrom_entry cfrom_entry_t;
typedef struct _cfrom_entry cfrom_dir_t;

/* ************************************************************************* */

struct _cfrom_entry {
	struct list_head list;
	cfrom_dir_t *parent;
	int type;
	int key;
	size_t length;
	union {
		uint32_t immediate;         // type = 0
		uint32_t CSRoffset;         // type = 1
		//cfrom_leaf_t leaf;          // type = 2
		uint32_t *leaf_buffer;      // type = 2
		struct list_head directory; // type = 3
	} u;
};

/* ************************************************************************* */

struct _cfrom {
	unsigned char version;
	uint32_t bus_info_blk[4];
	cfrom_dir_t rootdir;
};

/* ************************************************************************* */

#define CR_TYPE_IMMEDIATE 0
#define CR_TYPE_CSROFFSET 1
#define CR_TYPE_LEAF      2
#define CR_TYPE_DIRECTORY 3

#define CR_KEY_DESCRIPTOR         0x01
#define CR_KEY_BUS_DEPENDENT_INFO 0x02

#define CR_KEY_VENDOR             0x03
#define CR_KEY_VENDOR_ID          0x03

#define CR_KEY_HARDWARE_VERSION   0x04

#define CR_KEY_MODULE             0x07
#define CR_KEY_MODULE_ID          0x07
#define CR_KEY_NODE_CAPABILITIES  0x0C

#define CR_KEY_NODE_UNIQUE_ID     0x0D
#define CR_KEY_EUI64              0x0D

#define CR_KEY_UNIT_DIR     0x11
#define CR_KEY_SPECIFIER_ID 0x12
#define CR_KEY_VERSION      0x13
#define CR_KEY_MODEL_ID     0x17
#define CR_KEY_INSTANCE_DIR 0x18
#define CR_KEY_KEYWORD      0x19
#define CR_KEY_FEATURE      0x1A
#define CR_KEY_FEATURE_DIR  0x1A

#define CR_KEY_DIRECTOR_ID  0x20

/* ************************************************************************* */

extern int cfrom_init_rom(cfrom_t *rom);
extern int cfrom_get_rootdir(cfrom_t *rom, cfrom_dir_t **rootdir);

/* Lock/Unlock config rom for exclusive access. */
extern int cfrom_aquire_key(cfrom_t *rom);
extern int cfrom_release_key(cfrom_t *rom);

/* Create directories. */
extern int cfrom_create_directory(cfrom_dir_t **newdir);
extern int cfrom_create_unit_directory(cfrom_dir_t **unitdir, int swSpecID, int swVersion, int swModelID, char *swModelStr);

/* Add new entries into a directory. */
extern int cfrom_add_directory(cfrom_dir_t *dir, int key, cfrom_dir_t *subdir);
extern int cfrom_add_immediate(cfrom_dir_t *dir, int key, uint32_t value);
extern int cfrom_add_CSRoffset(cfrom_dir_t *dir, int key, uint32_t offset);
extern int cfrom_add_CSRaddress(cfrom_dir_t *dir, int key, uint64_t CSR_addr);
extern int cfrom_add_leaf(cfrom_dir_t *dir, int key, uint32_t *buffer, size_t buflen);
extern int cfrom_add_descriptor(cfrom_dir_t *dir, int key, int descriptor_type, int specifier_id, const unsigned char *buffer, size_t buflen);
extern int cfrom_add_string(cfrom_dir_t *dir, int key, const char *min_ascii);
extern int cfrom_add_text(cfrom_dir_t *dir, int key, const char *text, int textlen, int char_width, int char_set, int language);
extern int cfrom_add_icon(cfrom_dir_t *dir, int key, uint8_t palette_depth, uint8_t color_space,
		uint16_t language, uint16_t horz_scan, uint16_t vert_scan, void *palette, void *pixels);

/* Delete entries from a directory */
extern int cfrom_del_immediate(cfrom_entry_t *entry);
extern int cfrom_del_CSRoffset(cfrom_entry_t *entry);
extern int cfrom_del_leaf(cfrom_entry_t *entry);
extern int cfrom_del_directory(cfrom_dir_t *subdir);

/* Generate a ConfigROM from the tree structure */
extern int cfrom_generate(cfrom_t *rom, uint32_t *buffer, size_t *buflen);

/* Search for an entry in a directory */
extern int cfrom_search(cfrom_dir_t *dir, int type, int key, cfrom_entry_t **entry);

/* Check if the given string conforms to the minimal ascii format specified in IEEE 1212 */
extern int cfrom_check_minimal_ascii(const char *str);

/* ************************************************************************* */

#endif /* __CFROM_H__ */
/* end of file */

--Boundary-00=_JWZ3+Kgzb5/jf7m--




