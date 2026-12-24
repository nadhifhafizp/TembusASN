export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[];

export type Category = "TWK" | "TIU" | "TKP" | "SKB" | "SKT";
export type OptionLabel = "A" | "B" | "C" | "D" | "E";
export type AttemptStatus = "in_progress" | "completed";
export type BookmarkReason = "bookmark" | "wrong_answer";

export type Database = {
  public: {
    Tables: {
      exams: {
        Row: {
          id: string;
          title: string;
          description: string | null;
          batch_year: number;
          duration_minutes: number;
          passing_grade_twk: number;
          passing_grade_tiu: number;
          passing_grade_tkp: number;
          is_published: boolean;
          created_at: string;
        };
        Insert: {
          id?: string;
          title: string;
          description?: string | null;
          batch_year?: number;
          duration_minutes?: number;
          passing_grade_twk?: number;
          passing_grade_tiu?: number;
          passing_grade_tkp?: number;
          is_published?: boolean;
          created_at?: string;
        };
        Update: {
          id?: string;
          title?: string;
          description?: string | null;
          batch_year?: number;
          duration_minutes?: number;
          passing_grade_twk?: number;
          passing_grade_tiu?: number;
          passing_grade_tkp?: number;
          is_published?: boolean;
          created_at?: string;
        };
        Relationships: [];
      };
      questions: {
        Row: {
          id: string;
          exam_id: string | null;
          batch_year: number;
          category: Category;
          sub_topic: string;
          question_text: string;
          image_url: string | null;
          explanation: string;
          order_number: number | null;
          created_at: string;
        };
        Insert: {
          id?: string;
          exam_id?: string | null;
          batch_year?: number;
          category: Category;
          sub_topic: string;
          question_text: string;
          image_url?: string | null;
          explanation: string;
          order_number?: number | null;
          created_at?: string;
        };
        Update: {
          id?: string;
          exam_id?: string | null;
          batch_year?: number;
          category?: Category;
          sub_topic?: string;
          question_text?: string;
          image_url?: string | null;
          explanation?: string;
          order_number?: number | null;
          created_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "questions_exam_id_fkey";
            columns: ["exam_id"];
            isOneToOne: false;
            referencedRelation: "exams";
            referencedColumns: ["id"];
          },
        ];
      };
      options: {
        Row: {
          id: string;
          question_id: string;
          label: OptionLabel;
          option_text: string;
          image_url: string | null;
          score_weight: number;
        };
        Insert: {
          id?: string;
          question_id: string;
          label: OptionLabel;
          option_text: string;
          image_url?: string | null;
          score_weight: number;
        };
        Update: {
          id?: string;
          question_id?: string;
          label?: OptionLabel;
          option_text?: string;
          image_url?: string | null;
          score_weight?: number;
        };
        Relationships: [
          {
            foreignKeyName: "options_question_id_fkey";
            columns: ["question_id"];
            isOneToOne: false;
            referencedRelation: "questions";
            referencedColumns: ["id"];
          },
        ];
      };
      materials: {
        Row: {
          id: string;
          category: Category;
          sub_topic: string;
          title: string;
          slug: string;
          content_markdown: string;
          estimated_read_minutes: number;
          is_published: boolean;
          created_at: string;
        };
        Insert: {
          id?: string;
          category: Category;
          sub_topic: string;
          title: string;
          slug: string;
          content_markdown: string;
          estimated_read_minutes?: number;
          is_published?: boolean;
          created_at?: string;
        };
        Update: {
          id?: string;
          category?: Category;
          sub_topic?: string;
          title?: string;
          slug?: string;
          content_markdown?: string;
          estimated_read_minutes?: number;
          is_published?: boolean;
          created_at?: string;
        };
        Relationships: [];
      };
      user_attempts: {
        Row: {
          id: string;
          user_id: string;
          exam_id: string;
          started_at: string;
          finished_at: string | null;
          score_twk: number | null;
          score_tiu: number | null;
          score_tkp: number | null;
          status: AttemptStatus;
          created_at: string;
        };
        Insert: {
          id?: string;
          user_id: string;
          exam_id: string;
          started_at?: string;
          finished_at?: string | null;
          score_twk?: number | null;
          score_tiu?: number | null;
          score_tkp?: number | null;
          status?: AttemptStatus;
          created_at?: string;
        };
        Update: {
          id?: string;
          user_id?: string;
          exam_id?: string;
          started_at?: string;
          finished_at?: string | null;
          score_twk?: number | null;
          score_tiu?: number | null;
          score_tkp?: number | null;
          status?: AttemptStatus;
          created_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "user_attempts_exam_id_fkey";
            columns: ["exam_id"];
            isOneToOne: false;
            referencedRelation: "exams";
            referencedColumns: ["id"];
          },
        ];
      };
      user_answers: {
        Row: {
          id: string;
          attempt_id: string;
          question_id: string;
          option_id: string | null;
          is_flagged: boolean;
          updated_at: string;
        };
        Insert: {
          id?: string;
          attempt_id: string;
          question_id: string;
          option_id?: string | null;
          is_flagged?: boolean;
          updated_at?: string;
        };
        Update: {
          id?: string;
          attempt_id?: string;
          question_id?: string;
          option_id?: string | null;
          is_flagged?: boolean;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "user_answers_attempt_id_fkey";
            columns: ["attempt_id"];
            isOneToOne: false;
            referencedRelation: "user_attempts";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "user_answers_question_id_fkey";
            columns: ["question_id"];
            isOneToOne: false;
            referencedRelation: "questions";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "user_answers_option_id_fkey";
            columns: ["option_id"];
            isOneToOne: false;
            referencedRelation: "options";
            referencedColumns: ["id"];
          },
        ];
      };
      user_bookmarks: {
        Row: {
          id: string;
          user_id: string;
          question_id: string;
          reason: BookmarkReason;
          created_at: string;
        };
        Insert: {
          id?: string;
          user_id: string;
          question_id: string;
          reason?: BookmarkReason;
          created_at?: string;
        };
        Update: {
          id?: string;
          user_id?: string;
          question_id?: string;
          reason?: BookmarkReason;
          created_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "user_bookmarks_question_id_fkey";
            columns: ["question_id"];
            isOneToOne: false;
            referencedRelation: "questions";
            referencedColumns: ["id"];
          },
        ];
      };
      user_module_progress: {
        Row: {
          id: string;
          user_id: string;
          material_id: string;
          pretest_score: number | null;
          pretest_max: number | null;
          pretest_completed_at: string | null;
          material_read_at: string | null;
          posttest_score: number | null;
          posttest_max: number | null;
          posttest_completed_at: string | null;
          updated_at: string;
        };
        Insert: {
          id?: string;
          user_id: string;
          material_id: string;
          pretest_score?: number | null;
          pretest_max?: number | null;
          pretest_completed_at?: string | null;
          material_read_at?: string | null;
          posttest_score?: number | null;
          posttest_max?: number | null;
          posttest_completed_at?: string | null;
          updated_at?: string;
        };
        Update: {
          id?: string;
          user_id?: string;
          material_id?: string;
          pretest_score?: number | null;
          pretest_max?: number | null;
          pretest_completed_at?: string | null;
          material_read_at?: string | null;
          posttest_score?: number | null;
          posttest_max?: number | null;
          posttest_completed_at?: string | null;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "user_module_progress_material_id_fkey";
            columns: ["material_id"];
            isOneToOne: false;
            referencedRelation: "materials";
            referencedColumns: ["id"];
          },
        ];
      };
      exam_questions: {
        Row: {
          exam_id: string;
          question_id: string;
          order_number: number;
        };
        Insert: {
          exam_id: string;
          question_id: string;
          order_number: number;
        };
        Update: {
          exam_id?: string;
          question_id?: string;
          order_number?: number;
        };
        Relationships: [
          {
            foreignKeyName: "exam_questions_exam_id_fkey";
            columns: ["exam_id"];
            isOneToOne: false;
            referencedRelation: "exams";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "exam_questions_question_id_fkey";
            columns: ["question_id"];
            isOneToOne: false;
            referencedRelation: "questions";
            referencedColumns: ["id"];
          },
        ];
      };
      user_profiles: {
        Row: {
          user_id: string;
          display_name: string | null;
          track_type: string;
          formation_code: string;
          target_agency: string | null;
          target_role: string | null;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          user_id: string;
          display_name?: string | null;
          track_type?: string;
          formation_code: string;
          target_agency?: string | null;
          target_role?: string | null;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          user_id?: string;
          display_name?: string | null;
          track_type?: string;
          formation_code?: string;
          target_agency?: string | null;
          target_role?: string | null;
          created_at?: string;
          updated_at?: string;
        };
        Relationships: [];
      };
      user_presence: {
        Row: {
          user_id: string;
          last_seen_at: string;
        };
        Insert: {
          user_id: string;
          last_seen_at?: string;
        };
        Update: {
          user_id?: string;
          last_seen_at?: string;
        };
        Relationships: [];
      };
    };
    Views: {
      [_ in never]: never;
    };
    Functions: {
      get_public_platform_stats: {
        Args: Record<PropertyKey, never>;
        Returns: Record<string, unknown>;
      };
      get_skd_leaderboard: {
        Args: {
          p_exam_id?: string | null;
          p_formation_code?: string | null;
          p_limit?: number;
        };
        Returns: Record<string, unknown>;
      };
    };
    Enums: {
      [_ in never]: never;
    };
    CompositeTypes: {
      [_ in never]: never;
    };
  };
}

/**
 * Projection aman untuk mode CAT (`status = 'in_progress'`).
 * Sengaja tidak menyertakan `explanation` atau `score_weight`.
 */
export type SafeExamQuestion = Omit<
  Database["public"]["Tables"]["questions"]["Row"],
  "explanation"
> & {
  options: Omit<
    Database["public"]["Tables"]["options"]["Row"],
    "score_weight"
  >[];
};
