# Real-Time-Chat-Application

Academic project for a **Real-Time Chat Application** developed by **Team 9**, including a SQL Server database script (`team9.sql`) and a Windows Forms screens file (`TEAM_09(screens).rtf`).

## Technologies Used

- **Database:** Microsoft SQL Server
- **Query Language:** SQL
- **UI / Forms Document:** Windows Forms screens

## Database Schema Overview

The script creates `ChatAppDB` with **9 tables**, each populated with 20 sample records:

- `users`: Stores user IDs, unique emails, usernames, passwords, and statuses (`active`, `inactive`, `suspended`)
- `contacts`: Tracks contact links, statuses (`accepted`, `pending`, `blocked`), and creation timestamps
- `USER_SESSION`: Records login/logout times and session statuses (`active`, `closed`, `expired`)
- `messages`: Stores direct messages, message statuses, and soft-delete flags (`is_deleted`)
- `chat_groups`: Stores group names, creators, and creation timestamps
- `CHAT_HISTORY`: Logs which users viewed specific direct messages and when
- `group_messages`: Stores group chat messages, sender IDs, timestamps, and soft-delete flags
- `GROUP_MEMBER`: Tracks group membership, join timestamps, and roles (`admin`, `member`)
- `REPORT`: Stores system report types and generation timestamps

## Database Objects

- **View**
  - `vw_GroupMembers`: Lists group names, member usernames, and roles

- **Functions (10)**
  - **Scalar Functions**
    - `fn_GetTotalUserMessages`: Returns the total number of messages sent by a user
    - `fn_GetUserUnreadMessageCount`: Returns the count of non-deleted unread messages for a receiver
    - `fn_GetUserStatus`: Returns a user's current status (or `'Not Found'`)
    - `fn_GetGroupMemberRole`: Returns a user's role in a specific group (or `'Not a Member'`)
    - `fn_IsUserOnline`: Checks active sessions with a `NULL` logout time and returns `'Online'` or `'Offline'`
  - **Table-Valued Functions**
    - `fn_GetGroupMembers`: Returns member details, roles, and join dates for a group
    - `fn_GetUserContacts`: Returns a user's contact list along with user and relation statuses
    - `fn_GetGroupMessages`: Returns messages sent inside a specific group along with sender names
    - `fn_GetUserSessions`: Returns session history for a given user
    - `fn_GetReportsByType`: Returns reports filtered by report type

- **Stored Procedures (13)**
  - **User & Session Operations**
    - `sp_RegisterUser`: Validates duplicate user IDs/emails and registers a new active user
    - `sp_ChangePassword`: Verifies the old password, prevents reusing the same password, and updates the password
    - `sp_ManageUserSession`: Validates session status (`closed`, `expired`, `terminated`) and sets `logout_time`
  - **Direct Messaging & Contacts**
    - `sp_SendMessage`: Checks active sender, existing receiver, and block status before inserting a message
    - `sp_EditMessage`: Allows the sender to edit a non-deleted message and marks status as `'edited'`
    - `sp_DeleteMessage`: Performs a soft delete (`is_deleted = 1`, `status = 'deleted'`) if called by the sender
    - `sp_UpdateContactStatus`: Validates and updates a contact's status (`accepted`, `blocked`, `pending`, `rejected`)
  - **Group Operations**
    - `sp_CreateGroup`: Creates a group inside a transaction and adds the creator as `'admin'`
    - `sp_AddGroupMember`: Validates the group, active user, and duplicate membership before adding a member
    - `sp_RemoveGroupMember`: Removes a member from a group
    - `sp_LeaveGroup`: Allows a member to leave a group
    - `sp_UpdateGroupName`: Allows only a group `'admin'` to rename the group
    - `sp_SendGroupMessage`: Verifies active sender, existing group, and group membership before posting a message

- **Triggers (1)**
  - **Contact Validation Triggers**
    - `trg_NoSelfContact`: Prevents a user from setting themselves as their own contact (`user_id_FK = contact_user_id`) on `INSERT` or `UPDATE`

- **Test Queries**
  - Includes `SELECT` and `EXEC` statements at the end of the script to test both valid operations and intentional validation errors

## Project Structure

#text
.
- team9_3.sql            # SQL Server schema, sample records, database objects, and test queries
- TEAM_09(screens).rtf   # Windows Forms (screens) document for Team 9

## How to Run

* Open **SQL Server Management Studio (SSMS)** and connect to your SQL Server instance.
* Open `team9_3.sql` in a query window.
* Run the script on a fresh database environment (`CREATE DATABASE ChatAppDB` is at the top, so do not run it blindly if `ChatAppDB` already exists).
* Review the output of the built-in test queries at the bottom of the script (some test calls intentionally trigger validation errors).
* Open `TEAM_09(screens).rtf` in Word or a compatible viewer to inspect the Windows Forms screens document.
